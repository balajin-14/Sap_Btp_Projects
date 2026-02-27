/* global QUnit */
QUnit.config.autostart = false;

sap.ui.require(["locator/test/integration/AllJourneys"
], function () {
	QUnit.start();
});
