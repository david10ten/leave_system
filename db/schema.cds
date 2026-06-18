namespace leave.management;

entity Employees {
    key ID       : Integer;
    name         : String(100);
    email        : String(100);
    department   : String(50);
}

entity LeaveRequests {
    key ID       : Integer;// Unique identifier for each leave request
    employee     : Association to Employees;
    startDate    : Date;
    endDate      : Date;
    reason       : Composition of reason;
    status       : String(20);

}

entity reason {
    key ID       : Integer;// Unique identifier for each reason
    text         : String(500);
}
