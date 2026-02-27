sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/m/MessageToast"
], function (Controller, MessageToast) {
    "use strict";

    return Controller.extend("locationapp.controller.View1", {

        onAfterRendering: function () {
            this._setMap("India");
            this._updateCoordinates("-", "-");
        },
        onLocate: function () {
            if (!this._validateInput()) {
                return;
            }
            var query = [
                this.byId("keyword").getValue(),
                this.byId("city").getValue(),
                this.byId("state").getValue(),
                this.byId("pincode").getValue()
            ].filter(Boolean).join(", ");
            fetch(
                "https://nominatim.openstreetmap.org/search" +
                "?format=json&limit=10&addressdetails=1&q=" +
                encodeURIComponent(query)
            )
                .then(res => res.json())
                .then(data => {
                    if (!data || data.length === 0) {
                        MessageToast.show("No locations found");
                        return;
                    }
                    var oList = this.byId("resultList");
                    oList.removeAllItems();
                    // data.forEach(item => {
                    //     console.log(`lat :${item.lat}, Log:${item.lon}`);
                    // });

                    data.forEach(item => {
                        oList.addItem(new sap.m.StandardListItem({
                            title: item.display_name,
                            type: "Active",
                            customData: [
                                new sap.ui.core.CustomData({ key: "lat", value: item.lat }),
                                new sap.ui.core.CustomData({ key: "lon", value: item.lon })
                            ]
                        }));
                    }); 

                    oList.setVisible(true);
                    MessageToast.show(data.length + " locations found");
                });
        },

        onResultSelect: function (oEvent) {
            var oItem = oEvent.getParameter("listItem");
            // console.log(oItem.getCustomData()[0].getValue());
            // console.log(oItem.getCustomData()[1].getValue());
            if (!oItem) {
                MessageToast.show("Unable to read selected item");
                return;
            }
            var lat, lon;
            oItem.getCustomData().forEach(function (oData) {
                if (oData.getKey() === "lat") {
                    lat = oData.getValue();
                }
                if (oData.getKey() === "lon") {
                    lon = oData.getValue();
                }
            });
            if (!lat || !lon) {
                MessageToast.show("Location data missing");
                return;
            }
            this._updateCoordinates(lat, lon);
            this._setMap(lat + "," + lon);
            this.byId("resultList").setVisible(true);
        },

        _validateInput: function () {
            var keyword = this.byId("keyword").getValue();
            var city = this.byId("city").getValue();
            var pincode = this.byId("pincode").getValue();
            if (!keyword && !city && !pincode) {
                MessageToast.show("Enter a landmark or city / pincode");
                return false;
            }
            return true;
        },

        _updateCoordinates: function (lat, lon) {
            this.byId("latText").setText(lat);
            this.byId("lonText").setText(lon);
        },

        _setMap: function (query) {
            var oHtml = this.byId("mapHtml");
            var url =
                "https://www.google.com/maps?q=" +
                encodeURIComponent(query) +
                "&output=embed";
            oHtml.setContent(
                "<iframe " +
                "width='100%' height='400' style='border:0' " +
                "src='" + url + "'></iframe>"
            );
        },
        onReset: function () {
            var oList = this.byId("resultList");
            oList.removeAllItems();
            this._setMap("India");
        }

    });
});
