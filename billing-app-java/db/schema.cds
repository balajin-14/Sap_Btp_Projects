namespace billingApp.db;

entity Dealers {

    key dealerID          : String(2);
        dealerName        : String(100);
        fundAvailability  : Decimal(15, 2);
        limitAvailability : Decimal(15, 2);
        infOtherAmount    : Decimal(15, 2);
        infType           : String(50);
        models            : Association to many Models
                                on models.dealer = $self;
}

entity Models {

    key modelID            : String(10);
        modelCode          : String(50);
        modelDesc          : String(200);
        depotStock         : Integer;
        allocatedQty       : Integer;
        availableStock     : Integer;
        orderQty           : Integer;
        fundRequired       : Decimal(15, 2);
        allocationQty      : Integer default 0;
        perBikeValue       : Decimal(15, 2);
        orderValue         : Decimal(15, 2);
        fst                : Integer;
        black              : Integer;
        red                : Integer;
        yellow             : Integer;
        green              : Integer;
        rationalAllocation : Integer;
        snopAllocation     : Integer;
        svpoAllocation     : Integer;
        totalAllocation    : Integer;
        dealer             : Association to Dealers;
}
