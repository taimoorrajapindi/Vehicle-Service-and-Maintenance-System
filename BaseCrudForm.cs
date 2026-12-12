using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Windows.Forms;

namespace VehicleService
{
    public class BaseCrudForm : Form
    {
        protected string TableName;
        protected string IdColumn;
        protected string[] Columns;
        protected string CustomSelectSql;

        protected DataGridView grid = new DataGridView();
        protected Dictionary<string, TextBox> inputs = new Dictionary<string, TextBox>();

        public BaseCrudForm(string title, string tableName, string idColumn, string[] columns, string customSelectSql = null)
        {
            Text = title;
            TableName = tableName;
            IdColumn = idColumn;
            Columns = columns;
            CustomSelectSql = customSelectSql;

            Size = new Size(980, 520);
            StartPosition = FormStartPosition.CenterScreen;

            BuildUI();
            Load += (s, e) => LoadData();
        }

        private void BuildUI()
        {
            int x = 20, y = 15;
            foreach (string col in Columns)
            {
                Controls.Add(new Label { Text = col, Left = x, Top = y, AutoSize = true });
                TextBox tb = new TextBox { Left = x, Top = y + 20, Width = 120 };
                Controls.Add(tb);
                inputs[col] = tb;
                x += 135;
            }

            int btnY = 68;
            AddBtn("Add", 20, btnY, AddRow);
            AddBtn("Update", 120, btnY, UpdateRow);
            AddBtn("Delete", 220, btnY, DeleteRow);
            AddBtn("Refresh", 320, btnY, LoadData);

            grid.Left = 20;
            grid.Top = 110;
            grid.Width = 920;
            grid.Height = 350;
            grid.ReadOnly = true;
            grid.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            grid.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            grid.CellClick += Grid_CellClick;
            Controls.Add(grid);
        }

        private void AddBtn(string text, int x, int y, Action action)
        {
            Button b = new Button { Text = text, Left = x, Top = y, Width = 90, Height = 30 };
            b.Click += (s, e) => action();
            Controls.Add(b);
        }

        private void Grid_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            DataGridViewRow row = grid.Rows[e.RowIndex];
            foreach (string col in Columns)
            {
                if (grid.Columns.Contains(col))
                    inputs[col].Text = row.Cells[col].Value != null ? row.Cells[col].Value.ToString() : "";
            }
        }

        protected void LoadData()
        {
            try
            {
                string sql = CustomSelectSql ?? string.Format("SELECT * FROM {0} ORDER BY {1}", TableName, IdColumn);
                grid.DataSource = DBHelper.Query(sql);
            }
            catch (Exception ex)
            {
                MessageBox.Show(ex.Message);
            }
        }

        private void AddRow()
        {
            try
            {
                string cols = string.Join(", ", Columns);
                string vals = string.Join(", ", Columns.Select(c => "@" + c));
                SqlParameter[] args = Columns.Select(c => new SqlParameter("@" + c, inputs[c].Text.Trim())).ToArray();

                DBHelper.Run(string.Format("INSERT INTO {0} ({1}) VALUES ({2})", TableName, cols, vals), args);
                LoadData();
            }
            catch (Exception ex) { MessageBox.Show(ex.Message); }
        }

        private void UpdateRow()
        {
            try
            {
                string[] nonIdCols = Columns.Where(c => c != IdColumn).ToArray();
                string sets = string.Join(", ", nonIdCols.Select(c => c + " = @" + c));
                SqlParameter[] args = Columns.Select(c => new SqlParameter("@" + c, inputs[c].Text.Trim())).ToArray();

                DBHelper.Run(string.Format("UPDATE {0} SET {1} WHERE {2} = @{2}", TableName, sets, IdColumn), args);
                LoadData();
            }
            catch (Exception ex) { MessageBox.Show(ex.Message); }
        }

        private void DeleteRow()
        {
            try
            {
                DBHelper.Run(
                    string.Format("DELETE FROM {0} WHERE {1} = @id", TableName, IdColumn),
                    new SqlParameter("@id", inputs[IdColumn].Text.Trim())
                );
                LoadData();
            }
            catch (Exception ex) { MessageBox.Show(ex.Message); }
        }
    }
}
