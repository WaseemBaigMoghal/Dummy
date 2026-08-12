sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/m/MessageToast"
], function (Controller, MessageToast) {
    "use strict";

    return Controller.extend(
        "customerloyaltyrewards.dashboard.Dashboard",
        {

            onCustomersPress: function () {
                MessageToast.show("Customers selected");
            },

            onTransactionsPress: function () {
                MessageToast.show("Transactions selected");
            },

            onRedemptionsPress: function () {
                MessageToast.show("Redemptions selected");
            },

            onRefresh: function () {
                this.getView().getModel().refresh();
                MessageToast.show("Dashboard refreshed");
            }

        }
    );
});