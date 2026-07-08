using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using rumor;

public partial class login : System.Web.UI.Page
{
     Class1 getcon = new Class1();
     SqlConnection conn;

    public login() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        
    }

    protected void loginButton_Click(object sender, EventArgs e)
    {
        // Retrieve username and password from the form
        string usernameInput = username.Text;
        string passwordInput = password.Text;

        // Validate input - Check if fields are empty
        if (string.IsNullOrEmpty(usernameInput) || string.IsNullOrEmpty(passwordInput))
        {
            ShowAlert("Username and password are required.");
            return;
        }

        // SQL Query to fetch user details
        string query = "SELECT userId, name, email, phone FROM SS_Customers WHERE uname = @username AND pwd = @password";

        try
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                // Prepare the SQL command with parameters to prevent SQL injection
                cmd.Parameters.AddWithValue("@username", usernameInput);
                cmd.Parameters.AddWithValue("@password", passwordInput);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())  // Check if any record is found
                    {
                        // Store user details in session
                        Session["userId"] = reader["userId"].ToString();
                        Session["username"] = usernameInput;
                        Session["name"] = reader["name"].ToString();
                        Session["email"] = reader["email"].ToString();
                        Session["phone"] = reader["phone"].ToString();

                        // Redirect to the home page or dashboard
                        Response.Redirect("home.aspx");
                    }
                    else
                    {
                        // Invalid login credentials
                        ShowAlert("Invalid username or password.");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // Handle exception (log it or show a generic error message)
            ShowAlert("An error occurred: " + ex.Message);
        }
    }


    private void ShowAlert(string message)
    {
        // Using string concatenation instead of string interpolation
        string script = "alert('" + message + "');";
        ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
    }

 
}