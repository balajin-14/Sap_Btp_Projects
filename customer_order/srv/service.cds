using com.order as db from '../db/schema';

service CustomerService {

    entity Orders as projection on db.Orders
        actions {
            action submitOrder() returns Boolean;
            function getTotalAmount() returns Decimal(15,2);
        };

    entity Customers  as projection on db.Customers;
    entity OrderItems as projection on db.OrderItems;
    entity Products   as projection on db.Products;
    entity Deliveries as projection on db.Deliveries;
    entity Invoices   as projection on db.Invoices;
}
