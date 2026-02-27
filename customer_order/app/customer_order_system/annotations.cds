using from '../../srv/service';

using from '../../db/schema';


annotate CustomerService.Customers with @(
    
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : Name,
            Label : 'Name',
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataField',
            Value : Phone,
            Label : 'Phone',
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataField',
            Value : Email,
            Label : 'Email',
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataField',
            Value : City,
            Label : 'City',
            @UI.Importance : #High,
        },
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Customers',
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Customer Info',
            ID : 'CustomerInfo',
            Target : '@UI.FieldGroup#CustomerInfo1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Orders',
            Target : 'Orders/@UI.LineItem#Orders'
        }
    ],
    UI.FieldGroup #CustomerInfo : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Active,
                Label : 'Active',
            },
            {
                $Type : 'UI.DataField',
                Value : Address,
                Label : 'Address',
            },
            {
                $Type : 'UI.DataField',
                Value : City,
                Label : 'City',
            },
            {
                $Type : 'UI.DataField',
                Value : Country,
                Label : 'Country',
            },
            {
                $Type : 'UI.DataField',
                Value : createdAt,
            },
            {
                $Type : 'UI.DataField',
                Value : createdBy,
            },
            {
                $Type : 'UI.DataField',
                Value : CustomerType,
                Label : 'CustomerType',
            },
            {
                $Type : 'UI.DataField',
                Value : Email,
                Label : 'Email',
            },
            {
                $Type : 'UI.DataField',
                Value : Name,
                Label : 'Name',
            },
            {
                $Type : 'UI.DataField',
                Value : Phone,
                Label : 'Phone',
            },
            {
                $Type : 'UI.DataField',
                Value : PostalCode,
                Label : 'PostalCode',
            },
            {
                $Type : 'UI.DataField',
                Value : State,
                Label : 'State',
            },
            {
                $Type : 'UI.DataField',
                Value : RegistrationDate,
                Label : 'RegistrationDate',
            },
        ],
    },
    UI.FieldGroup #CustomerInfo1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Name,
                Label : 'Name',
            },
            {
                $Type : 'UI.DataField',
                Value : Phone,
                Label : 'Phone',
            },
            {
                $Type : 'UI.DataField',
                Value : Email,
                Label : 'Email',
            },
            {
                $Type : 'UI.DataField',
                Value : Address,
                Label : 'Address',
            },
            {
                $Type : 'UI.DataField',
                Value : City,
                Label : 'City',
            },
            {
                $Type : 'UI.DataField',
                Value : State,
                Label : 'State',
            },
            {
                $Type : 'UI.DataField',
                Value : Country,
                Label : 'Country',
            },
            {
                $Type : 'UI.DataField',
                Value : Active,
                Label : 'Active',
            },
            {
                $Type : 'UI.DataField',
                Value : CustomerType,
                Label : 'CustomerType',
            },
            {
                $Type : 'UI.DataField',
                Value : PostalCode,
                Label : 'PostalCode',
            },
            {
                $Type : 'UI.DataField',
                Value : RegistrationDate,
                Label : 'RegistrationDate',
            },
        ],
    },
    UI.HeaderInfo : {
        TypeName : 'Customer',
        TypeNamePlural : 'Customers',
        TypeImageUrl : 'sap-icon://customer',
        Title : {
            $Type : 'UI.DataField',
            Value : Name,
        },
    },
    UI.DataPoint #Email : {
        $Type : 'UI.DataPointType',
        Value : Email,
        Title : 'Email',
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Type',
            ID : 'Name',
            Target : '@UI.FieldGroup#Name',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Active',
            ID : 'Active',
            Target : '@UI.FieldGroup#Active',
        },
    ],
    UI.FieldGroup #Phone : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Phone,
            },
        ],
    },
    UI.FieldGroup #Name : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : CustomerType,
            },
        ],
    },
    UI.FieldGroup #Active : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Active,
            },
        ],
    },
    UI.DeleteHidden : true,
    );


annotate CustomerService.Orders with @(

        UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : OrderNumber,
        },
        TypeName : 'Order',
        TypeNamePlural : 'Orders',
    },
    UI.LineItem #Orders : [
        { $Type : 'UI.DataField', Value : OrderNumber, Label : 'Order Number' },
        { $Type : 'UI.DataField', Value : OrderDate, Label : 'Order Date' },
        { $Type : 'UI.DataField', Value : Status, Label : 'Status' },
        { $Type : 'UI.DataField', Value : TotalAmount, Label : 'Total Amount' },
        { $Type : 'UI.DataField', Value : TrackingNumber, Label : 'Tracking Number' },
        { $Type : 'UI.DataField', Value : PaymentStatus, Label : 'Payment Status' }
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Ordered Items',
            ID : 'OrderedItems',
            Target : 'Items/@UI.LineItem#OrderItems',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Delivery Details',
            ID : 'DeliveryDetails',
            Target : '@UI.FieldGroup#DeliveryDetails',
        },
    ],
    UI.FieldGroup #DeliveryDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Carrier,
                Label : 'Carrier',
            },
            {
                $Type : 'UI.DataField',
                Value : customer_ID,
                Label : 'customer_ID',
            },
            {
                $Type : 'UI.DataField',
                Value : DeliveredDate,
                Label : 'DeliveredDate',
            },
            {
                $Type : 'UI.DataField',
                Value : ExpectedDelivery,
                Label : 'ExpectedDelivery',
            },
            {
                $Type : 'UI.DataField',
                Value : Notes,
                Label : 'Notes',
            },
            {
                $Type : 'UI.DataField',
                Value : PaymentMethod,
                Label : 'PaymentMethod',
            },
            {
                $Type : 'UI.DataField',
                Value : PaymentStatus,
                Label : 'PaymentStatus',
            },
            {
                $Type : 'UI.DataField',
                Value : Priority,
                Label : 'Priority',
            },
            {
                $Type : 'UI.DataField',
                Value : ShippingAddress,
                Label : 'ShippingAddress',
            },
            {
                $Type : 'UI.DataField',
                Value : Status,
                Label : 'Status',
            },
            {
                $Type : 'UI.DataField',
                Value : TotalAmount,
                Label : 'TotalAmount',
            },
            {
                $Type : 'UI.DataField',
                Value : TrackingNumber,
                Label : 'TrackingNumber',
            },
        ],
    },
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'CustomerService.getTotalAmount',
            Label : 'getTotalAmount',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'CustomerService.submitOrder',
            Label : 'submitOrder',
        },
    ],
);

annotate CustomerService.OrderItems with @(


        UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : ID,
        },
        TypeName : 'OrderItem',
        TypeNamePlural : 'OrderItems',
    },
     UI.LineItem #OrderItems : [
        {
            $Type : 'UI.DataField',
            Value : Quantity,
            Label : 'Quantity'
        },
        {
            $Type : 'UI.DataField',
            Value : UnitPrice,
            Label : 'Unit Price'
        },
        {
            $Type : 'UI.DataField',
            Value : DiscountPct,
            Label : 'Discount (%)'
        },
        {
            $Type : 'UI.DataField',
            Value : TaxPct,
            Label : 'Tax (%)'
        },
        {
            $Type : 'UI.DataField',
            Value : LineTotal,
            Label : 'Line Total'
        }
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Ordered Items Details',
            ID : 'OrderedItemsDetails',
            Target : '@UI.FieldGroup#OrderedItemsDetails',
        },
    ],
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForAnnotation',
            Target : '@UI.ConnectedFields#connected',
            Label : 'hbef',
        },
    ],
    UI.ConnectedFields #connected : {
        $Type : 'UI.ConnectedFieldsType',
        Template : '{Quantity} {LineTotal}',
        Data : {
            $Type : 'Core.Dictionary',
            Quantity : {
                $Type : 'UI.DataField',
                Value : Quantity,
            },
            LineTotal : {
                $Type : 'UI.DataField',
                Value : LineTotal,
            },
        },
    },
    UI.FieldGroup #_ : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : order_ID,
                Label : 'order_ID',
            },
            {
                $Type : 'UI.DataField',
                Value : product_ID,
                Label : 'product_ID',
            },
            {
                $Type : 'UI.DataField',
                Value : UnitPrice,
                Label : 'UnitPrice',
            },
            {
                $Type : 'UI.DataField',
                Value : Quantity,
                Label : 'Quantity',
            },
            {
                $Type : 'UI.DataField',
                Value : TaxPct,
                Label : 'TaxPct',
            },
            {
                $Type : 'UI.DataField',
                Value : DiscountPct,
                Label : 'DiscountPct',
            },
            {
                $Type : 'UI.DataField',
                Value : LineTotal,
                Label : 'LineTotal',
            },
        ],
    },
    UI.FieldGroup #OrderedItemsDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : order.Items.DiscountPct,
                Label : 'DiscountPct',
            },
            {
                $Type : 'UI.DataField',
                Value : order.Items.LineTotal,
                Label : 'LineTotal',
            },
            {
                $Type : 'UI.DataField',
                Value : order.Items.order_ID,
                Label : 'order_ID',
            },
            {
                $Type : 'UI.DataField',
                Value : order.Items.product_ID,
                Label : 'product_ID',
            },
            {
                $Type : 'UI.DataField',
                Value : order.Items.Quantity,
                Label : 'Quantity',
            },
            {
                $Type : 'UI.DataField',
                Value : order.Items.TaxPct,
                Label : 'TaxPct',
            },
            {
                $Type : 'UI.DataField',
                Value : order.Items.UnitPrice,
                Label : 'UnitPrice',
            },
        ],
    },);

annotate CustomerService.Products with @(

        UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : Name,
        },
        TypeName : 'Product',
        TypeNamePlural : 'Products',
            ImageUrl : ImageURL,
    },
     UI.LineItem #tableView : [
        {
            $Type : 'UI.DataField',
            Value : Category,
            Label : 'Category',
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataField',
            Value : Brand,
            Label : 'Brand',
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataField',
            Value : Price,
            Label : 'Price',
            @UI.Importance : #High,
        },
        {
            $Type : 'UI.DataField',
            Value : Stock,
            Label : 'Stock',
            @UI.Importance : #High,
        },
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Products',
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Product Details',
            ID : 'ProductDetails',
            Target : '@UI.FieldGroup#ProductDetails',
        },
    ],
    UI.FieldGroup #ProductDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Name,
                Label : 'Name',
            },
            {
                $Type : 'UI.DataField',
                Value : Brand,
                Label : 'Brand',
            },
            {
                $Type : 'UI.DataField',
                Value : Category,
                Label : 'Category',
            },
            {
                $Type : 'UI.DataField',
                Value : Description,
                Label : 'Description',
            },
            {
                $Type : 'UI.DataField',
                Value : Dimensions,
                Label : 'Dimensions',
            },
            {
                $Type : 'UI.DataField',
                Value : IsActive,
                Label : 'IsActive',
            },
            {
                $Type : 'UI.DataField',
                Value : Price,
                Label : 'Price',
            },
            {
                $Type : 'UI.DataField',
                Value : SKU,
                Label : 'SKU',
            },
            {
                $Type : 'UI.DataField',
                Value : Stock,
                Label : 'Stock',
            },
        ],
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Price ',
            ID : 'Name',
            Target : '@UI.FieldGroup#Name',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Active',
            ID : 'IsActive',
            Target : '@UI.FieldGroup#IsActive',
        },
    ],
    UI.FieldGroup #image : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : ImageURL,
            },
            {
                $Type : 'UI.DataField',
                Value : Name,
                Label : 'Name',
            },
        ],
    },
    UI.FieldGroup #Name : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Price,
              
            },
        ],
    },
    UI.FieldGroup #IsActive : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : IsActive,
            },
        ],
    },
);

annotate CustomerService.Products with {
    ImageURL @(
        UI.IsImageURL : true,
        )
};

