using { cuid } from '@sap/cds/common';

namespace my.data;

type Gender : String enum {
    male;
    female;
}

entity Customers : cuid {
    name : String;
    phone : String;
    gender : Gender;
}

entity Orders : cuid {
    orderNO : Integer;
    productName : String;
    quantity : Integer;
    price : Decimal;
}