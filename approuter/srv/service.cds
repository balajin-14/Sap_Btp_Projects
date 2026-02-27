using { my.data as db } from '../db/schema';

service MyService {
    @(restrict : [
        {
            grant : ['*'],
            to    : ['ADMIN']
        },
        {
            grant : ['READ'],
            to    : ['CUSTOMER']
        }
    ])
    entity Customers as projection on db.Customers;

    @(restrict : [
        {
            grant : ['*'], 
            to    : ['ADMIN']
        },
        {
            grant : ['READ','CREATE'], 
            to    : ['CUSTOMER']
        }
    ])
    entity Orders as projection on db.Orders;
}