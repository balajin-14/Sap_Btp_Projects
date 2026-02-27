sap.ui.define([
  "sap/fe/core/PageController",
  "sap/ui/core/Core"
], function (PageController, Core) {
  "use strict";

  return PageController.extend(
    "customerordersystem.ext.controller.CustomersListExt",
    {
      onToggleTheme: function () {
        console.log("✅ Toggle theme clicked");

        const sCurrentTheme = Core.getConfiguration().getTheme();
        console.log("Current theme:", sCurrentTheme);

        const sNewTheme = sCurrentTheme === "sap_horizon_dark"
          ? "sap_horizon"
          : "sap_horizon_dark";

        console.log("Switching to:", sNewTheme);

        Core.applyTheme(sNewTheme);
      }
    }
  );
});
