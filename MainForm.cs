using System;
using System.Drawing;
using System.Windows.Forms;

namespace VehicleService
{
    public class MainForm : Form
    {
        public MainForm()
        {
            Text = "Vehicle Service Management System";
            Size = new Size(460, 380);
            StartPosition = FormStartPosition.CenterScreen;

            Controls.Add(new Label
            {
                Text = "Vehicle Service Dashboard",
                Font = new Font("Segoe UI", 13, FontStyle.Bold),
                Left = 110,
                Top = 20,
                AutoSize = true
            });

            AddNavButton("Customers", 40, 70, () => new CustomerForm().ShowDialog());
            AddNavButton("Service Centers", 230, 70, () => new ServiceCenterForm().ShowDialog());
            AddNavButton("Service Types", 40, 130, () => new ServiceTypeForm().ShowDialog());
            AddNavButton("Vehicles", 230, 130, () => new VehicleForm().ShowDialog());
            AddNavButton("Employees", 40, 190, () => new EmployeeForm().ShowDialog());
            AddNavButton("Appointments", 230, 190, () => new AppointmentForm().ShowDialog());
            AddNavButton("Invoices", 40, 250, () => new InvoiceForm().ShowDialog());
            AddNavButton("Payments", 230, 250, () => new PaymentForm().ShowDialog());
        }

        private void AddNavButton(string title, int x, int y, Action onClick)
        {
            Button btn = new Button { Text = title, Left = x, Top = y, Width = 170, Height = 42 };
            btn.Click += (s, e) => onClick();
            Controls.Add(btn);
        }
    }
}
