using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using rumor;

public partial class view_requested_status : System.Web.UI.Page
{
    Class1 getcon = new Class1();
    SqlConnection conn;

    public view_requested_status() 
    {
        conn = getcon.connect(); 
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadRequestedDesigns();
        }
    }

    private void LoadRequestedDesigns()
    {
        if (Session["userId"] == null)
        {
            Response.Redirect("login.aspx");
            return;
        }

        string userId = Session["userId"].ToString();

        string query = "SELECT DesignID, CustomizedImagePath, RequestDate, RequestedUsername, Status FROM New_Requested_Design WHERE RequestedUserID = @UserID";

        using (SqlCommand cmd = new SqlCommand(query, conn))
        {
            cmd.Parameters.AddWithValue("@UserID", userId);
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptDesigns.DataSource = dt;
                rptDesigns.DataBind();
            }
        }
    }

    // Helper function to assign status class dynamically
    protected string GetStatusClass(string status)
    {
        switch (status)
        {
            case "Pending":
                return "status-pending";
            case "Approved":
                return "status-approved";
            case "Rejected":
                return "status-rejected";
            default:
                return "";
        }
    }


}
