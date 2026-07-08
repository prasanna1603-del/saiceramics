using System;
using System.Data;
using System.Web.UI;
using System.Data.SqlClient;
using rumor;

public partial class view_dealer_details : Page
{
    Class1 getcon = new Class1();
    SqlConnection conn;

    public view_dealer_details() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDealerDetails();
        }
    }

    private void LoadDealerDetails()
    {
        try
        {
            string query = "SELECT Dealer_Name, Dealer_Address, Contract_Starts_From, Contract_Ends_on, Contact, ReStock FROM SS_Dealers";
            SqlCommand cmd = new SqlCommand(query, conn);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                foreach (DataRow row in dt.Rows)
                {
                    string dealerCard =
                        "<div class='dealer-card'>" +
                            "<h3>" + row["Dealer_Name"] + "</h3>" +
                            "<p><strong>Address:</strong> " + row["Dealer_Address"] + "</p>" +
                            "<p><strong>Contract Start:</strong> " + Convert.ToDateTime(row["Contract_Starts_From"]).ToString("dd/MM/yyyy") + "</p>" +
                            "<p><strong>Contract End:</strong> " + Convert.ToDateTime(row["Contract_Ends_on"]).ToString("dd/MM/yyyy") + "</p>" +
                            "<p><strong>Contact:</strong> " + row["Contact"] + "</p>" +
                            "<p><strong>Restock:</strong> " + row["ReStock"] + "</p>" +
                        "</div>";
                    dealerContainer.InnerHtml += dealerCard;
                }
            }
            else
            {
                dealerContainer.InnerHtml = "<p style='color: blue;'>No dealers found.</p>";
            }
        }
        catch (Exception ex)
        {
            dealerContainer.InnerHtml = "<p style='color: red;'>Error loading dealer details: " + ex.Message + "</p>";
        }
        
    }
}
