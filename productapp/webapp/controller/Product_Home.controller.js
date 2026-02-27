sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/ui/model/json/JSONModel",
    "sap/m/MessageToast",
    "sap/m/MessageBox",
    "sap/ui/core/Fragment",
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator",
    "sap/ui/model/Sorter"
], function (
    Controller,
    JSONModel,
    MessageToast,
    MessageBox,
    Fragment,
    Filter,
    FilterOperator,
    Sorter
) {
    "use strict";

    return Controller.extend("productapp.controller.Product_Home", {

        onInit: function () {
            this.getView().setModel(new JSONModel({
                showProducts: true,
                showSuppliers: false
            }), "viewState");

            this._bDescending = false;
        },

        /* ===================== View Switch ===================== */

        onShowProducts: function () {
            const oVM = this.getView().getModel("viewState");
            oVM.setProperty("/showProducts", true);
            oVM.setProperty("/showSuppliers", false);
        },

        onShowSuppliers: function () {
            const oVM = this.getView().getModel("viewState");
            oVM.setProperty("/showProducts", false);
            oVM.setProperty("/showSuppliers", true);
        },

        /* ===================== Search ===================== */

        onSearch: function (oEvent) {
            const sQuery = oEvent.getSource().getValue();
            const aFilters = sQuery
                ? [new Filter("name", FilterOperator.Contains, sQuery)]
                : [];

            this.byId("productTable")?.getBinding("items")?.filter(aFilters);
            this.byId("supplierTable")?.getBinding("items")?.filter(aFilters);
        },

        /* ===================== Sort ===================== */

        onSort: function () {
            this._bDescending = !this._bDescending;

            this.byId("productTable")
                .getBinding("items")
                .sort(new Sorter("price", this._bDescending));
        },

        /* ===================== Avatar / Profile ===================== */

        onAvatarPress: async function (oEvent) {
            if (!this._oProfilePopover) {
                this._oProfilePopover = await Fragment.load({
                    id: this.getView().getId(),
                    name: "productapp.view.fragment.ProfilePopover",
                    controller: this
                });
                this.getView().addDependent(this._oProfilePopover);
            }
            this._oProfilePopover.openBy(oEvent.getSource());
        },

        onLogoutPress: function () {
            this._oProfilePopover?.close();
            MessageToast.show("Logged out");
        },

        /* ===================== Create Supplier ===================== */

        onCreateSupplier: async function () {
            if (!this._oSupplierDialog) {
                this._oSupplierDialog = await Fragment.load({
                    id: this.getView().getId(),
                    name: "productapp.view.fragment.CreateSupplier",
                    controller: this
                });
                this.getView().addDependent(this._oSupplierDialog);
            }

            this.getView().setModel(new JSONModel({
                name: "",
                email: "",
                phone: "",
                address: "",
                city: "",
                country: "",
                supplierCode: "",
                rating: null,
                active: true
            }), "formData");

            this.byId("saveSupplierBtn").setEnabled(true);
            this._oSupplierDialog.open();
        },

        onSaveSupplier: async function () {
            const oView = this.getView();
            const oSaveBtn = this.byId("saveSupplierBtn");

            if (!oSaveBtn.getEnabled()) return;

            oSaveBtn.setEnabled(false);
            oView.setBusy(true);

            try {
                const oPayload = oView.getModel("formData").getData();

                await oView.getModel()
                    .bindList("/Suppliers")
                    .create(oPayload)
                    .created();

                MessageToast.show("Supplier created");
                this.byId("supplierTable").getBinding("items").refresh();
                this._oSupplierDialog.close();
            } catch {
                MessageBox.error("Supplier creation failed");
                oSaveBtn.setEnabled(true);
            } finally {
                oView.setBusy(false);
            }
        },

        onCancelSupplier: function () {
            this._oSupplierDialog?.close();
        },

        /* ===================== Create Product ===================== */

        onCreateProduct: async function () {
            if (!this._oProductDialog) {
                this._oProductDialog = await Fragment.load({
                    id: this.getView().getId(),
                    name: "productapp.view.fragment.CreateProduct",
                    controller: this
                });
                this.getView().addDependent(this._oProductDialog);
            }

            this.getView().setModel(new JSONModel({
                name: "",
                description: "",
                price: null,
                currency: "INR",
                stock: null,
                status: "Active",
                imageUrl: "",
                supplier_ID: null
            }), "productForm");

            this.byId("saveProductBtn").setEnabled(true);
            this._oProductDialog.open();
        },

        onSupplierSelected: function (oEvent) {
            const oItem = oEvent.getParameter("selectedItem");
            this.getView().getModel("productForm")
                .setProperty("/supplier_ID", oItem.getKey());
        },

        onSaveProduct: async function () {
            const oView = this.getView();
            const oSaveBtn = this.byId("saveProductBtn");

            if (!oSaveBtn.getEnabled()) return;

            oSaveBtn.setEnabled(false);
            oView.setBusy(true);

            try {
                const oPayload = oView.getModel("productForm").getData();

                await oView.getModel()
                    .bindList("/Products")
                    .create(oPayload)
                    .created();

                MessageToast.show("Product created");
                this.byId("productTable").getBinding("items").refresh();
                this._oProductDialog.close();
            } catch {
                MessageBox.error("Product creation failed");
                oSaveBtn.setEnabled(true);
            } finally {
                oView.setBusy(false);
            }
        },

        onCancelProduct: function () {
            this._oProductDialog?.close();
        },

        /* ===================== Delete ===================== */

        onDeleteProduct: function (oEvent) {
            const oCtx = oEvent.getSource().getParent().getBindingContext();
            if (!oCtx) return;

            MessageBox.confirm("Delete product?", {
                onClose: async (sAction) => {
                    if (sAction === MessageBox.Action.OK) {
                        await oCtx.delete();
                        MessageToast.show("Product deleted");
                    }
                }
            });
        },

        onDeleteSupplier: function (oEvent) {
            const oCtx = oEvent.getSource().getParent().getBindingContext();
            if (!oCtx) return;

            MessageBox.confirm("Delete supplier?", {
                onClose: async (sAction) => {
                    if (sAction === MessageBox.Action.OK) {
                        await oCtx.delete();
                        MessageToast.show("Supplier deleted");
                    }
                }
            });
        },

        /* ===================== Navigation ===================== */

        onPress: function (oEvent) {
            const sId = oEvent.getSource().getBindingContext().getProperty("ID");
            this.getOwnerComponent().getRouter()
                .navTo("RouteProductObject", { productId: sId });
        },

        onSupplierPress: function (oEvent) {
            const sId = oEvent.getSource().getBindingContext().getProperty("ID");
            this.getOwnerComponent().getRouter()
                .navTo("RouteSupplierObject", { supplierId: sId });
        }
    });
});
