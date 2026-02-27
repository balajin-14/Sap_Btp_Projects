/*global QUnit*/

sap.ui.define([
	"locator/controller/Map.controller"
], function (Controller) {
	"use strict";

	QUnit.module("Map Controller");

	QUnit.test("I should test the Map controller", function (assert) {
		var oAppController = new Controller();
		oAppController.onInit();
		assert.ok(oAppController);
	});

});
