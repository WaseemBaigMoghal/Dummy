sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"customerloyaltyrewards/customerloyaltyreward/test/integration/pages/CustomersList.gen",
	"customerloyaltyrewards/customerloyaltyreward/test/integration/pages/CustomersObjectPage.gen"
], function (JourneyRunner, CustomersListGenerated, CustomersObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('customerloyaltyrewards/customerloyaltyreward') + '/test/flp.html#app-preview',
        pages: {
			onTheCustomersListGenerated: CustomersListGenerated,
			onTheCustomersObjectPageGenerated: CustomersObjectPageGenerated
        },
        async: true
    });

    return runner;
});

