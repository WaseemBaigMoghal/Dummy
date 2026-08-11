namespace CAPSTONE;
using { cuid, managed } from '@sap/cds/common';

@assert.unique: { customerID: [customerID] }
entity Customers : cuid, managed {
  customerID: String(36) @mandatory;
  name: String(100);
  email: String(100);
  totalPoints: Integer;
  tier: String(50);
  transactions: Composition of many Transactions on transactions.customer = $self;
  redemptions: Composition of many Redemptions on redemptions.customer = $self;
}

@assert.unique: { txnID: [txnID] }
entity Transactions : cuid, managed {
  txnID: String(36) @mandatory;
  channel: String(20);
  amount: Decimal(10,2);
  txnDate: DateTime;
  pointsEarned: Integer;
  customer: Association to Customers;
}

@assert.unique: { redeemID: [redeemID] }
entity Redemptions : cuid, managed {
  redeemID: String(36) @mandatory;
  pointsUsed: Integer;
  redeemDate: DateTime;
  remarks: String(255);
  customer: Association to Customers;
}

