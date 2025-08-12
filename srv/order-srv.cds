
using { db } from '../db/order.cds';
// using { sap.common.Currencies as curr } from '@sap/cds/common';


service MyService {
// entity  Currencies as projection on curr.texts;
entity customer as projection on db.Customers;
entity Header as projection on db.Header;
entity Items as projection on db.Items;
// entity OrderTypes as projection on db.OrderTypes;
// entity PurOrgs as projection on db.PurOrgs;
    

}

