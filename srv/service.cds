using { CAPSTONE as my } from '../db/schema.cds';

@path: '/service/cAPSTONE'
@requires: 'authenticated-user'
service cAPSTONESrv {
  @odata.draft.enabled
  entity Customers as projection on my.Customers;
  entity Transactions as projection on my.Transactions;
  entity Redemptions as projection on my.Redemptions;
}