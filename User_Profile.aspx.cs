using System;
using System.Data.SqlClient;
using rumor;

public partial class User_Profile : System.Web.UI.Page
{
    Class1 getcon = new Class1();
     SqlConnection conn;

     public User_Profile() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["username"] == null)
        {
            Response.Redirect("login.aspx");
        }

        if (!IsPostBack)
        {
            string username = Session["username"].ToString();
            string query = "SELECT name, email, phone, uname, pwd, dob, userId, ProfilePath FROM SS_Customers WHERE uname = @username";
              SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@username", username);

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    string rname = reader["name"].ToString();
                    string email = reader["email"].ToString();
                    string phone = reader["phone"].ToString();
                    string dob = reader["dob"].ToString();
                    string profilePath = reader["ProfilePath"].ToString();

                    // Store the data in session variables
                    Session["rname"] = rname;
                    Session["email"] = email;
                    Session["phone"] = phone;
                    Session["dob"] = dob;
                    Session["profilePath"] = profilePath;
                }
                reader.Close();
            
        }
    }

    protected void btnEdit_Click(object sender, EventArgs e)
    {
        // Show the edit section
        editSection.Style["display"] = "block";
        txtEmail.Text = Session["email"].ToString();
        txtPhone.Text = Session["phone"].ToString();
        txtDob.Text = Session["dob"].ToString();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        // Get new values from the textboxes
        string newEmail = txtEmail.Text;
        string newPhone = txtPhone.Text;
        string newDob = txtDob.Text;
        string username = Session["username"].ToString();
        string query = "UPDATE SS_Customers SET email = @newEmail, phone = @newPhone, dob = @newDob WHERE uname = @username";

         SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@newEmail", newEmail);
            cmd.Parameters.AddWithValue("@newPhone", newPhone);
            cmd.Parameters.AddWithValue("@newDob", newDob);
            cmd.Parameters.AddWithValue("@username", username);

            cmd.ExecuteNonQuery();
        

        // Update session variables with new data
        Session["email"] = newEmail;
        Session["phone"] = newPhone;
        Session["dob"] = newDob;

        // Hide the edit section
        editSection.Style["display"] = "none";
    }

    protected void btnViewCart_Click(object sender, EventArgs e)
    {
        // Redirect to the cart page
        Response.Redirect("User_Cart.aspx");
    }

    protected void btnViewOrders_Click(object sender, EventArgs e)
    {
        // Redirect to the orders page
        Response.Redirect("view_orders.aspx");
    }
    protected void btnViewdesigns_Click(object sender, EventArgs e)
    {
        // Redirect to the orders page
        Response.Redirect("view_requested_status.aspx");
    }
}
