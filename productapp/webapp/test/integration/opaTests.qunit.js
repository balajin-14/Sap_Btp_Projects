/* global QUnit */
QUnit.config.autostart = false;

sap.ui.require(["productapp/test/integration/AllJourneys"
], function () {
	QUnit.start();
});
