using {leave.management as lm} from '../db/schema';

service LeaveService {

    @odata.draft.enabled

    @UI.LineItem: [
        { Value: employeeName, Label: 'Employee' },
        { Value: startDate },
        { Value: endDate },
        { Value: reason },
        { Value: status }
    ]
    entity LeaveRequests as projection on lm.LeaveRequests;

    entity Employees as projection on lm.Employees;
}