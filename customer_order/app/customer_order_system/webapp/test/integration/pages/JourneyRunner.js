sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"customerordersystem/test/integration/pages/CustomersList",
	"customerordersystem/test/integration/pages/CustomersObjectPage",
	"customerordersystem/test/integration/pages/OrdersObjectPage"
], function (JourneyRunner, CustomersList, CustomersObjectPage, OrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('customerordersystem') + '/test/flp.html#app-preview',
        pages: {
			onTheCustomersList: CustomersList,
			onTheCustomersObjectPage: CustomersObjectPage,
			onTheOrdersObjectPage: OrdersObjectPage
        },
        async: true
    });

    return runner;
});

