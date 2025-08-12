namespace db;

using { cuid,managed } from '@sap/cds/common';

entity Header : managed {
 key orderId: String(10) ;
  // orderType: Association to  OrderTypes;
  orderType: String(4);
  orderDate: Date;
  customer: Association to Customers;
  // purOrg: association to PurOrgs;
  purOrg:  String(4);
  navToItems: Composition of many Items on navToItems.ID = $self.orderId;
}


entity Customers : cuid {
 customer: String(40);  
}
// entity PurOrgs : cuid {
//   purOrg: String(4);  
// }
// entity OrderTypes : cuid {
//   orderType: String(4);  
// }

entity Items : cuid, managed {
  navToHeader: Association to Header;
  plant: String(4);
  material: String(18);
  quantiy: Decimal(15, 2);
  value: Decimal(15, 2);
  Currencies: String(3);
}
