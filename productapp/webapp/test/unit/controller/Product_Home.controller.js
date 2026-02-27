/*global QUnit*/

sap.ui.define([
	"productapp/controller/Product_Home.controller"
], function (Controller) {
	"use strict";

	QUnit.module("Product_Home Controller");

	QUnit.test("I should test the Product_Home controller", function (assert) {
		var oAppController = new Controller();
		oAppController.onInit();
		assert.ok(oAppController);
	});

});
