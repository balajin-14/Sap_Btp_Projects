sap.ui.define([
  "sap/ui/core/mvc/Controller",
  "sap/m/MessageBox"
], function (Controller, MessageBox) {
  "use strict";

  return Controller.extend("productapp.controller.Product_Object", {

    onInit: function () {
      this._oRouter = this.getOwnerComponent().getRouter();
      this._oRouter
        .getRoute("RouteProductObject")
        .attachPatternMatched(this._onMatched, this);
    },

    _onMatched: function (oEvent) {
      const sProductId = oEvent.getParameter("arguments")?.productId;

      if (!sProductId) {
        MessageBox.error("Product ID not found");
        return;
      }

      const oView = this.getView();
      oView.setBusy(true);

      oView.bindElement({
        path: `/Products('${sProductId}')`,
        events: {
          dataRequested: function () {
            oView.setBusy(true);
          },
          dataReceived: function (oEvent) {
            oView.setBusy(false);

            if (!oEvent.getParameter("data")) {
              MessageBox.error("Product not found");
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
          .getRoute("RouteProductObject")
          .detachPatternMatched(this._onMatched, this);
      }
    }

  });
});
