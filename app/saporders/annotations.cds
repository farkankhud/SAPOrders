using MyService as service from '../../srv/order-srv';
annotate service.Header with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'orderId',
                Value : orderId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'orderType',
                Value : orderType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'orderDate',
                Value : orderDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'purOrg',
                Value : purOrg,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'orderId',
            Value : orderId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'orderType',
            Value : orderType,
        },
        {
            $Type : 'UI.DataField',
            Label : 'orderDate',
            Value : orderDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'purOrg',
            Value : purOrg,
        },
    ],
);

annotate service.Header with {
    customer @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'customer',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : customer_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'customer',
            },
        ],
    }
};

