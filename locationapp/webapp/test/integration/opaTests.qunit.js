/* global QUnit */
QUnit.config.autostart = false;

sap.ui.require(["locationapp/test/integration/AllJourneys"
], function () {
	QUnit.start();
});
