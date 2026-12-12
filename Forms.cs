namespace VehicleService
{
    public class CustomerForm : BaseCrudForm
    {
        public CustomerForm() : base("Customers", "Customer", "CID",
            new[] { "CID", "Name", "PNo", "Email", "Address" }) { }
    }

    public class ServiceCenterForm : BaseCrudForm
    {
        public ServiceCenterForm() : base("Service Centers", "ServiceCenter", "CenterID",
            new[] { "CenterID", "Name", "Location", "PNo" }) { }
    }

    public class ServiceTypeForm : BaseCrudForm
    {
        public ServiceTypeForm() : base("Service Types", "ServiceType", "ST_ID",
            new[] { "ST_ID", "Name", "Description", "BaseCost" }) { }
    }

    public class VehicleForm : BaseCrudForm
    {
        public VehicleForm() : base("Vehicles", "Vehicle", "VID",
            new[] { "VID", "CID", "Year", "Make", "Model", "RegNo" }) { }
    }

    public class EmployeeForm : BaseCrudForm
    {
        public EmployeeForm() : base("Employees", "Employee", "EID",
            new[] { "EID", "CenterID", "Name", "Role", "PNo" }) { }
    }

    public class AppointmentForm : BaseCrudForm
    {
        public AppointmentForm() : base("Appointments", "Appointment", "AP_ID",
            new[] { "AP_ID", "VID", "EID", "CenterID", "ST_ID", "AppDate", "Status" }) { }
    }

    public class InvoiceForm : BaseCrudForm
    {
        public InvoiceForm() : base("Invoices", "Invoice", "INV_ID",
            new[] { "INV_ID", "AP_ID", "TotalAmount", "IssueDate" },
            "SELECT INV_ID, AP_ID, TotalAmount, dbo.fn_TotalPaid(INV_ID) AS PaidAmount, IssueDate FROM Invoice ORDER BY INV_ID") { }
    }

    public class PaymentForm : BaseCrudForm
    {
        public PaymentForm() : base("Payments", "Payment", "PayID",
            new[] { "PayID", "INV_ID", "Method", "Amount" }) { }
    }
}
