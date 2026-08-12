sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/ui/model/json/JSONModel"
], function (Controller, JSONModel) {
    "use strict";

    return Controller.extend("customerloyaltyrewards.controller.Dashboard", {

        onInit: function () {
            var oView = this.getView();

            oView.setModel(new JSONModel({
                customerCount: 0,
                transactionCount: 0,
                totalPoints: 0,
                redeemedPoints: 0
            }), "dashboard");

            this._loadDashboardData();
        },

        _loadDashboardData: function () {
            var oModel = this.getView().getModel();
            var oDashboardModel = this.getView().getModel("dashboard");

            var pCustomers = oModel.bindList("/Customers")
                .requestContexts(0, 1000);

            var pTransactions = oModel.bindList("/Transactions")
                .requestContexts(0, 1000);

            var pRedemptions = oModel.bindList("/Redemptions")
                .requestContexts(0, 1000);

            Promise.all([
                pCustomers,
                pTransactions,
                pRedemptions
            ]).then(function (aResults) {

                var aCustomers = aResults[0];
                var aTransactions = aResults[1];
                var aRedemptions = aResults[2];

                var iTotalPoints = 0;
                var iRedeemedPoints = 0;

                aCustomers.forEach(function (oContext) {
                    iTotalPoints += Number(
                        oContext.getProperty("totalPoints")
                    ) || 0;
                });

                aRedemptions.forEach(function (oContext) {
                    iRedeemedPoints += Number(
                        oContext.getProperty("pointsUsed")
                    ) || 0;
                });

                oDashboardModel.setData({
                    customerCount: aCustomers.length,
                    transactionCount: aTransactions.length,
                    totalPoints: iTotalPoints,
                    redeemedPoints: iRedeemedPoints
                });

            }).catch(function (oError) {
                console.error("Error loading dashboard data:", oError);
            });
        },

        onRefresh: function () {
            this._loadDashboardData();
        }

    });
});