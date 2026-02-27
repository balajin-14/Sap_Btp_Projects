sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/m/MessageBox"
], function (Controller, MessageBox) {
    "use strict";

    return Controller.extend("productapp.controller.Supplier_Object", {

        onInit: function () {
            this._oRouter = this.getOwnerComponent().getRouter();
            this._oRouter
                .getRoute("RouteSupplierObject")
                .attachPatternMatched(this._onMatched, this);
        },

        _onMatched: function (oEvent) {
            const sSupplierId = oEvent.getParameter("arguments")?.supplierId;

            if (!sSupplierId) {
                MessageBox.error("Supplier ID not found");
                return;
            }

            const oView = this.getView();
            oView.setBusy(true);

            oView.bindElement({
                path: `/Suppliers('${sSupplierId}')`,
                events: {
                    dataRequested: function () {
                        oView.setBusy(true);
                    },
                    dataReceived: function (oEvent) {
                        oView.setBusy(false);

                        if (!oEvent.getParameter("data")) {
                            MessageBox.error("Supplier not found");
                        }
                    }
                }
            });
        },

        onNavBack: function () {
            this._oRouter.navTo("RouteProductHome", {}, true);
        },

        onExit: function () {
            if (this._oRouter) {
                this._oRouter
                    .getRoute("RouteSupplierObject")
                    .detachPatternMatched(this._onMatched, this);
            }
        }

    });
});
