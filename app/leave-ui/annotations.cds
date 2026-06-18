    using LeaveService as service from '../../srv/leave_service';

    annotate service.LeaveRequests with @(
        UI.LineItem : [
            {
                $Type : 'UI.DataField',
                Label : 'Employee ID',
                Value : ID
            },
            {
                $Type : 'UI.DataField',
                Label : 'Employee Name',
                Value : employee.name
            },
            {
                $Type : 'UI.DataField',
                Label : 'Start Date',
                Value : startDate
            },
            {
                $Type : 'UI.DataField',
                Label : 'End Date',
                Value : endDate
            },
            {
                $Type : 'UI.DataField',
                Label : 'Reason',
                Value : reason
            },
            {
                $Type : 'UI.DataField',
                Label : 'Status',
                Value : status
            }
        ],

        UI.FieldGroup #General : {
            $Type : 'UI.FieldGroupType',
            Data : [
                {
                    $Type : 'UI.DataField',
                    Label : 'Employee ID',
                    Value : ID
                },
                {
                    $Type : 'UI.DataField',
                    Label : 'Employee Name',
                    Value : employee.name
                },
                {
                    $Type : 'UI.DataField',
                    Label : 'Start Date',
                    Value : startDate
                },
                {
                    $Type : 'UI.DataField',
                    Label : 'End Date',
                    Value : endDate
                },
                {
                    $Type : 'UI.DataField',
                    Label : 'Reason',
                    Value : reason
                },
                {
                    $Type : 'UI.DataField',
                    Label : 'Status',
                    Value : status
                }
            ]
        },

        UI.Facets : [
            {
                $Type : 'UI.ReferenceFacet',
                ID : 'GeneralInformation',
                Label : 'General Information',
                Target : '@UI.FieldGroup#General'
            }
        ]
    );