using { cAPSTONESrv } from '../srv/service.cds';

annotate cAPSTONESrv.Customers with @UI.HeaderInfo: { TypeName: 'Customer', TypeNamePlural: 'Customers', Title: { Value: customerID } };
annotate cAPSTONESrv.Customers with {
  ID @UI.Hidden @Common.Text: { $value: customerID, ![@UI.TextArrangement]: #TextOnly }
};
annotate cAPSTONESrv.Customers with @UI.Identification: [{ Value: customerID }];
annotate cAPSTONESrv.Customers with {
  customerID @title: 'Customer ID';
  name @title: 'Name';
  email @title: 'Email';
  totalPoints @title: 'Total Points';
  tier @title: 'Tier';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate cAPSTONESrv.Customers with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: customerID },
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: totalPoints },
 { $Type: 'UI.DataField', Value: tier }
];

annotate cAPSTONESrv.Customers with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: customerID },
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: email },
 { $Type: 'UI.DataField', Value: totalPoints },
 { $Type: 'UI.DataField', Value: tier },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate cAPSTONESrv.Customers with {
  transactions @Common.Label: 'Transactions';
  redemptions @Common.Label: 'Redemptions'
};

annotate cAPSTONESrv.Customers with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' },
  { $Type : 'UI.ReferenceFacet', ID : 'Transactions', Target : 'transactions/@UI.LineItem' },
  { $Type : 'UI.ReferenceFacet', ID : 'Redemptions', Target : 'redemptions/@UI.LineItem' }
];

annotate cAPSTONESrv.Customers with @UI.SelectionFields: [
  customerID
];

annotate cAPSTONESrv.Transactions with @UI.HeaderInfo: { TypeName: 'Transaction', TypeNamePlural: 'Transactions', Title: { Value: txnID } };
annotate cAPSTONESrv.Transactions with {
  ID @UI.Hidden @Common.Text: { $value: txnID, ![@UI.TextArrangement]: #TextOnly }
};
annotate cAPSTONESrv.Transactions with @UI.Identification: [{ Value: txnID }];
annotate cAPSTONESrv.Transactions with {
  customer @Common.ValueList: {
    CollectionPath: 'Customers',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: customer_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'customerID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'name'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'totalPoints'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'tier'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate cAPSTONESrv.Transactions with {
  txnID @title: 'Transaction ID';
  channel @title: 'Channel';
  amount @title: 'Amount';
  txnDate @title: 'Transaction Date';
  pointsEarned @title: 'Points Earned';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate cAPSTONESrv.Transactions with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: txnID },
 { $Type: 'UI.DataField', Value: channel },
 { $Type: 'UI.DataField', Value: amount },
 { $Type: 'UI.DataField', Value: txnDate },
 { $Type: 'UI.DataField', Value: pointsEarned }
];

annotate cAPSTONESrv.Transactions with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: txnID },
 { $Type: 'UI.DataField', Value: channel },
 { $Type: 'UI.DataField', Value: amount },
 { $Type: 'UI.DataField', Value: txnDate },
 { $Type: 'UI.DataField', Value: pointsEarned },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate cAPSTONESrv.Transactions with {
  customer @Common.Text: { $value: customer.customerID, ![@UI.TextArrangement]: #TextOnly }
};

annotate cAPSTONESrv.Transactions with {
  customer @Common.Label: 'Customer'
};

annotate cAPSTONESrv.Transactions with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate cAPSTONESrv.Transactions with @UI.SelectionFields: [
  customer_ID
];

annotate cAPSTONESrv.Redemptions with @UI.HeaderInfo: { TypeName: 'Redemption', TypeNamePlural: 'Redemptions', Title: { Value: redeemID } };
annotate cAPSTONESrv.Redemptions with {
  ID @UI.Hidden @Common.Text: { $value: redeemID, ![@UI.TextArrangement]: #TextOnly }
};
annotate cAPSTONESrv.Redemptions with @UI.Identification: [{ Value: redeemID }];
annotate cAPSTONESrv.Redemptions with {
  customer @Common.ValueList: {
    CollectionPath: 'Customers',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: customer_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'customerID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'name'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'email'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'totalPoints'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'tier'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate cAPSTONESrv.Redemptions with {
  redeemID @title: 'Redemption ID';
  pointsUsed @title: 'Points Used';
  redeemDate @title: 'Redemption Date';
  remarks @title: 'Remarks';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate cAPSTONESrv.Redemptions with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: redeemID },
 { $Type: 'UI.DataField', Value: pointsUsed },
 { $Type: 'UI.DataField', Value: redeemDate },
 { $Type: 'UI.DataField', Value: remarks }
];

annotate cAPSTONESrv.Redemptions with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: redeemID },
 { $Type: 'UI.DataField', Value: pointsUsed },
 { $Type: 'UI.DataField', Value: redeemDate },
 { $Type: 'UI.DataField', Value: remarks },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate cAPSTONESrv.Redemptions with {
  customer @Common.Text: { $value: customer.customerID, ![@UI.TextArrangement]: #TextOnly }
};

annotate cAPSTONESrv.Redemptions with {
  customer @Common.Label: 'Customer'
};

annotate cAPSTONESrv.Redemptions with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate cAPSTONESrv.Redemptions with @UI.SelectionFields: [
  customer_ID
];

