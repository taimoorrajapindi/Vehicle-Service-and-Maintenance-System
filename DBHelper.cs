using System.Data;
using System.Data.SqlClient;

namespace VehicleService
{
    public static class DBHelper
    {
        public static string ConnString =
            @"Server=localhost;Database=VehicleServiceDB;Trusted_Connection=True;TrustServerCertificate=True;";

        public static DataTable Query(string sqlOrProc, bool isProc = false, params SqlParameter[] args)
        {
            using (SqlConnection con = new SqlConnection(ConnString))
            using (SqlCommand cmd = new SqlCommand(sqlOrProc, con))
            {
                cmd.CommandType = isProc ? CommandType.StoredProcedure : CommandType.Text;
                if (args != null && args.Length > 0)
                    cmd.Parameters.AddRange(args);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt;
                }
            }
        }

        public static int Run(string sql, params SqlParameter[] args)
        {
            using (SqlConnection con = new SqlConnection(ConnString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                if (args != null && args.Length > 0)
                    cmd.Parameters.AddRange(args);

                con.Open();
                return cmd.ExecuteNonQuery();
            }
        }
    }
}
