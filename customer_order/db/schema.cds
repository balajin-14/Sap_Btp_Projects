using {
  cuid,
  managed
} from '@sap/cds/common';

namespace com.order;

@assert.unique: {
  EmailUnique: [Email],
  PhoneUnique: [Phone]
}
entity Customers : cuid, managed {
  Name             : String(100);
  Email            : String(100);
  Phone            : String(30);

  Address          : String(255);
  City             : String(60);
  State            : String(60);
  PostalCode       : String(10);
  Country          : String(60);

  CustomerType     : String(30); // e.g. Individual, Business
  RegistrationDate : Date; // auto-set by UI or backend
  Active           : Boolean default true;

  Orders           : Composition of many Orders on Orders.customer = $self;
}

/* ============================================================
   ORDERS
   ============================================================ */
@assert.unique: {
  OrderNumberUnique : [ OrderNumber ]
}
entity Orders : cuid, managed {

  OrderNumber      : String(20);
  OrderDate        : Date @default: $now;

  Status           : String enum {
                       New;
                       Processing;
                       Completed;
                       Cancelled;
                     } default 'New';

  Priority         : String(30);   // High, Medium, Low

  customer         : Association to Customers;

  PaymentMethod    : String(30);   // UPI, Card, Wallet, Cash
  PaymentStatus    : String enum {
                       Pending;
                       Paid;
                       Failed;
                     } default 'Pending';

  ShippingAddress  : String(255);
  ExpectedDelivery : Date;
  DeliveredDate    : Date;

  TrackingNumber   : String(50);
  Carrier          : String(50);   // DHL, BlueDart, FedEx

  Items            : Composition of many OrderItems
                       on Items.order = $self;

  Notes            : String(255);
  TotalAmount      : Decimal(15,2);
}

/* ============================================================
   ORDER ITEMS
   ============================================================ */
@assert.unique: {NoDuplicateProductInOrder: [
  order,
  product
]}
entity OrderItems : cuid, managed {

  order       : Association to Orders;
  product     : Association to Products;

  Quantity    : Integer;
  UnitPrice   : Decimal(15, 2);
  DiscountPct : Decimal(5, 2);
  TaxPct      : Decimal(5, 2);

  LineTotal   : Decimal(15, 2);
}

/* ============================================================
   PRODUCTS
   ============================================================ */
@assert.unique: {
  SKUUnique  : [SKU],
  NameUnique : [Name]
}
entity Products : cuid, managed {

  SKU         : String(40);
  Name        : String(100);
  Description : String(255);
  Category    : String(60);
  Brand       : String(60);

  Price       : Decimal(15,2);
  Stock       : Integer;

  Weight      : Decimal(10,2);
  Dimensions  : String(50);

  ImageURL    : String(500)  @UI.IsImageURL : true;

  IsActive    : Boolean default true;
}

entity Deliveries : cuid, managed {

  order            : Association to Orders;

  DeliveryDate     : Date;
  Status           : String(30);
  Carrier          : String(50);
  TrackingNumber   : String(50);
  EstimatedArrival : Date;
}

entity Invoices : cuid, managed {

  order          : Association to Orders;

  InvoiceDate    : Date;
  SubTotal       : Decimal(15, 2);
  TaxAmount      : Decimal(15, 2);
  DiscountAmount : Decimal(15, 2);
  NetAmount      : Decimal(15, 2);

  PaymentMethod  : String(30);
}
