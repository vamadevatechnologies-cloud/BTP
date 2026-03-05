using EmployeeService from '../../srv/empservice';

annotate EmployeeService.Employees with @(

UI.HeaderInfo : {
    TypeName       : 'Employee',
    TypeNamePlural : 'Employees',
    Title          : {
        Value : name
    },
    Description    : {
        Value : email
    }
},

UI.LineItem : [

    {
        $Type : 'UI.DataField',
        Value : ID,
        Label : 'Employee ID'
    },

    {
        $Type : 'UI.DataField',
        Value : name,
        Label : 'Employee Name'
    },

    {
        $Type : 'UI.DataField',
        Value : email,
        Label : 'Email'
    },

    {
        $Type : 'UI.DataField',
        Value : salary,
        Label : 'Salary'
    },

    {
        $Type : 'UI.DataField',
        Value : deptno.name,
        Label : 'Department'
    },

    {
        $Type : 'UI.DataField',
        Value : grade,
        Label : 'Grade'
    }

],

UI.SelectionFields : [
    name,
    email,
    deptno_deptno
],

UI.Identification : [

    {
        $Type : 'UI.DataField',
        Value : ID,
        Label : 'Employee ID'
    },

    {
        $Type : 'UI.DataField',
        Value : name,
        Label : 'Employee Name'
    },

    {
        $Type : 'UI.DataField',
        Value : email,
        Label : 'Email'
    }

],

UI.FieldGroup #EmployeeDetails : {

    Data : [

        {
            $Type : 'UI.DataField',
            Value : name,
            Label : 'Employee Name'
        },

        {
            $Type : 'UI.DataField',
            Value : email,
            Label : 'Email Address'
        },

        {
            $Type : 'UI.DataField',
            Value : salary,
            Label : 'Salary'
        },

        {
            $Type : 'UI.DataField',
            Value : deptno_deptno,
            Label : 'Department'
        },

        {
            $Type : 'UI.DataField',
            Value : grade,
            Label : 'Grade'
        }

    ]

},

UI.Facets : [

    {
        $Type : 'UI.ReferenceFacet',
        Label : 'Employee Information',
        Target : '@UI.FieldGroup#EmployeeDetails'
    }

]

);


annotate EmployeeService.Employees with {

deptno_deptno @(
    Common.ValueList : {
        Label : 'Department',
        CollectionPath : 'Departments',
        Parameters : [

            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : deptno_deptno,
                ValueListProperty : 'deptno'
            },

            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name'
            }

        ]
    }
);

};


annotate EmployeeService.Departments with @(

UI.LineItem : [

    {
        $Type : 'UI.DataField',
        Value : deptno,
        Label : 'Department Number'
    },

    {
        $Type : 'UI.DataField',
        Value : name,
        Label : 'Department Name'
    }

]

);