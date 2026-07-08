using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using rumor;
public partial class Emp_Login : System.Web.UI.Page
{
    Class1 getcon = new Class1();
     SqlConnection conn;

    public Emp_Login() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        lblError.Text = "";
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
          string query = "SELECT E_ID, E_Name, Email FROM SS_Employees WHERE E_Name = @EName AND E_Password = @EPassword";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@EName", txtEName.Text.Trim());
                cmd.Parameters.AddWithValue("@EPassword", txtPassword.Text.Trim());

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read()) // If login successful
                {
                    Session["E_Name"] = reader["E_Name"].ToString();
                    Session["E_ID"] = reader["E_ID"].ToString();
                    Session["Email"] = reader["Email"].ToString(); // Store Email in session

                    Response.Redirect("Employee_HomePage.aspx"); // Redirect to homepage
                }
                else
                {
                    lblError.Text = "Invalid username or password.";
                }
            }
    }
}
