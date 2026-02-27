package customer.billing_app_java;

import java.math.BigDecimal;
import java.util.List;
import org.springframework.stereotype.Component;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import cds.gen.billingapp.db.Models;

@Component
@ServiceName("DealerService")
public class ModelHandler implements EventHandler {

    @Before(event = { "CREATE", "UPDATE" }, entity = "DealerService.Models")
    public void beforeSaveModels(List<Models> models) {

        for (Models model : models) {

            if (model.getDepotStock() != null && model.getAllocatedQty() != null) {

                int availableStock = model.getDepotStock() - model.getAllocatedQty();

                if (availableStock < 0) {
                    throw new RuntimeException(
                            "Allocated quantity cannot exceed depot stock.");
                }

                model.setAvailableStock(availableStock);
            }

            if (model.getAllocationQty() != null &&
                    model.getPerBikeValue() != null) {

                BigDecimal orderValue = model.getPerBikeValue()
                        .multiply(BigDecimal.valueOf(
                                model.getAllocationQty()));

                model.setOrderValue(orderValue);
            }

            if (model.getOrderValue() != null) {
                model.setFundRequired(model.getOrderValue());
            }
        }
    }
}