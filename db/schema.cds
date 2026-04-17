namespace my.sales;

using { cuid, managed } from '@sap/cds/common';

entity SalesOrder : cuid, managed {

  SalesOrderNo  : String(20);
  OverallStatus : String(20);
  TotalAmount   : Decimal(15,2);

  Items : Composition of many SalesOrderItem
            on Items.salesOrder = $self;
};

entity SalesOrderItem : cuid, managed {

  salesOrder : Association to SalesOrder;

  ItemNo         : String(10);
  ProductID      : String(30);
  DeliveryStatus : String(20);
  Quantity       : Integer;
};