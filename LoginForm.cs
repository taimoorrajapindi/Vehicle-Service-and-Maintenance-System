using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Windows.Forms;

namespace VehicleService
{
    public class LoginForm : Form
    {
        private TextBox txtUser = new TextBox { Left = 140, Top = 70, Width = 180 };
        private TextBox txtPass = new TextBox { Left = 140, Top = 110, Width = 180, UseSystemPasswordChar = true };
        private Button btnLogin = new Button { Text = "Login", Left = 140, Top = 155, Width = 100, Height = 32 };

        public LoginForm()
        {
            Text = "Vehicle Service - Login";
            Size = new Size(400, 260);
            StartPosition = FormStartPosition.CenterScreen;

            Controls.Add(new Label { Text = "LOGIN", Font = new Font("Segoe UI", 14, FontStyle.Bold), Left = 155, Top = 20, AutoSize = true });
            Controls.Add(new Label { Text = "Username:", Left = 55, Top = 73, AutoSize = true });
            Controls.Add(new Label { Text = "Password:", Left = 55, Top = 113, AutoSize = true });
            Controls.AddRange(new Control[] { txtUser, txtPass, btnLogin });

            btnLogin.Click += BtnLogin_Click;
            AcceptButton = btnLogin;
        }

        private void BtnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = DBHelper.Query(
                    "sp_Login",
                    true,
                    new SqlParameter("@Username", txtUser.Text.Trim()),
                    new SqlParameter("@Password", txtPass.Text)
                );

                if (dt.Rows.Count > 0)
                {
                    MainForm main = new MainForm();
                    main.FormClosed += (s, args) => Close();
                    main.Show();
                    Hide();
                }
                else
                {
                    MessageBox.Show("Invalid username or password.");
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Database Error: " + ex.Message);
            }
        }
    }
}
