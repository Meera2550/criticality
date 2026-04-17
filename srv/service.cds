using my.sales as db from '../db/schema';

service SalesService {

  annotate db.SalesOrder with @UI: {
    HeaderInfo: {
      TypeName: 'Sales Order',
      TypeNamePlural: 'Sales Orders',
      Title:       { Value: SalesOrderNo },
      Description: { Value: OverallStatus }
    },

    LineItem: [
      { Value: SalesOrderNo, Criticality: Criticality },
      { Value: OverallStatus },
      { Value: TotalAmount }
    ],

    Identification: [
      { Value: SalesOrderNo },
      { Value: OverallStatus },
      { Value: TotalAmount }
    ],
    
    FieldGroup #creators : {
        Data : [
          {Value : createdAt },
          {Value: createdBy},
          {Value : modifiedAt}
        ]
        
    },

    Facets: [
      {
        $Type  : 'UI.ReferenceFacet',
        Label  : 'General Information',
        Target : '@UI.Identification'
      },
      {
        $Type : 'UI.ReferenceFacet',
        Label  : 'Creator',
        Target : '@UI.FieldGroup#creators'

      },
      {
        $Type  : 'UI.ReferenceFacet',
        Label  : 'Items',
        Target : 'Items/@UI.LineItem'
      }
    ]
  };

  entity SalesOrders as projection on db.SalesOrder {

    key ID,
    SalesOrderNo,
    OverallStatus,
    TotalAmount,

    /* ✅ Header criticality (calculated in CDS) */
    case
      when OverallStatus = 'BLOCKED'   then 1
      when OverallStatus = 'OPEN'      then 2
      when OverallStatus = 'COMPLETED' then 3
      else 0
    end as Criticality : Integer,

    Items
  };

  /**
   * ============================
   * Sales Order Items
   * ============================
   */
  @UI: {
    LineItem: [
      { Value: ItemNo },
      { Value: ProductID, Criticality: ItemCriticality },
      { Value: DeliveryStatus },
      { Value: Quantity }
    ]
  }
  entity SalesOrderItems as projection on db.SalesOrderItem {

    key ID,
    salesOrder,
    ItemNo,
    ProductID,
    DeliveryStatus,
    Quantity,

    /* ✅ Item criticality (calculated in CDS) */
    case
      when DeliveryStatus = 'DELAYED'   then 1
      when DeliveryStatus = 'PARTIAL'   then 2
      when DeliveryStatus = 'DELIVERED' then 3
      else 0
    end as ItemCriticality : Integer
  };

}