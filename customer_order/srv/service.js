const cds = require("@sap/cds");

module.exports = cds.service.impl(function () {

  const { Orders, OrderItems, Products } = this.entities;

  /* ============================================================
     BEFORE CREATE / UPDATE → CALCULATE LINE TOTAL
     ============================================================ */
  this.before(["CREATE", "UPDATE"], OrderItems, async (req) => {
    const data = req.data;

    // Fetch product price if not provided
    if (!data.UnitPrice && data.product_ID) {
      const product = await SELECT.one(Products).where({ ID: data.product_ID });
      if (!product) req.error(404, "Product not found");
      data.UnitPrice = product.Price;
    }

    if (data.Quantity && data.UnitPrice != null) {
      const base = data.Quantity * data.UnitPrice;
      const discount = base * ((data.DiscountPct || 0) / 100);
      const taxable = base - discount;
      const tax = taxable * ((data.TaxPct || 0) / 100);

      // round to 2 decimals
      data.LineTotal = Number((taxable + tax).toFixed(2));
    }
  });

  /* ============================================================
     AFTER CREATE / UPDATE / DELETE → UPDATE ORDER TOTAL
     ============================================================ */
  this.after(["CREATE", "UPDATE", "DELETE"], OrderItems, async (_, req) => {
    const orderID = req.data?.order_ID || req.params?.[0]?.order_ID;
    if (!orderID) return;

    const items = await SELECT.from(OrderItems).where({ order_ID: orderID });
    const total = items.reduce((sum, i) => sum + Number(i.LineTotal || 0), 0);

    await UPDATE(Orders, orderID).set({
      TotalAmount: Number(total.toFixed(2))
    });
  });

  /* ============================================================
     BOUNDED FUNCTION: getTotalAmount
     ============================================================ */
  this.on("getTotalAmount", Orders, async (req) => {
    const orderID = req.params.at(-1).ID;
    const order = await SELECT.one(Orders).where({ ID: orderID });
    return order?.TotalAmount ?? 0;
  });

  /* ============================================================
     BOUNDED ACTION: submitOrder
     ============================================================ */
  this.on("submitOrder", Orders, async (req) => {
  const orderID = req.params.at(-1).ID;
  const tx = cds.tx(req);

  // 1️⃣ Fetch order
  const order = await tx.read(Orders, orderID);
  if (!order) {
    req.error(404, "Order not found");
  }

  // 2️⃣ Allow submit ONLY from New or Draft
  if (order.Status !== "New" && order.Status !== "Draft") {
    req.error(
      400,
      `Order cannot be submitted. Current status: ${order.Status}`
    );
  }

  // 3️⃣ Validate order items exist
  const items = await tx.read(OrderItems).where({ order_ID: orderID });
  if (!items.length) {
    req.error(400, "Order has no items. Add items before submitting.");
  }

  // 4️⃣ Move order to PROCESSING
  await tx.update(Orders, orderID).set({
    Status: "Processing"
  });

  return {
    message: "Order submitted successfully",
    orderID,
    newStatus: "Processing"
  };
});

});
