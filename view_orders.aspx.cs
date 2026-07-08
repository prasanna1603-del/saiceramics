using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using rumor;

public partial class view_orders : System.Web.UI.Page
{
    Class1 getcon = new Class1();
    SqlConnection conn;

    public view_orders()
    {
        conn = getcon.connect();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            hdnPopupStatus.Value = "closed"; // Default to closed
            LoadOrders();
        }

    }


    private void LoadOrders()
{
    if (Session["userId"] != null)
    {
        string email = Session["email"].ToString();

        string query = "SELECT *, " +
                       "CASE WHEN Payment_Mode = 'RazorPay Link' AND (Payment_Id IS NULL OR Payment_Id = '') " +
                       "THEN 1 ELSE 0 END AS ShowUpdateButton " +
                       "FROM SS_Orders WHERE UserEmailId = @Email ORDER BY DateofPurchase DESC";

        using (SqlConnection conn = getcon.connect())
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    OrdersRepeater.DataSource = dt;
                    OrdersRepeater.DataBind();
                }
            }
        }
    }
    else
    {
        Response.Redirect("login.aspx");
    }
}

    

    protected void btnUpdatePayment_Click(object sender, EventArgs e)
{
    string orderId = hiddenOrderId.Value; // Get order ID from hidden field
    string paymentId = txtPaymentId.Text;

    if (!string.IsNullOrEmpty(orderId) && !string.IsNullOrEmpty(paymentId))
    {
          string query = "UPDATE SS_Orders SET Payment_Id = @PaymentID WHERE order_id = @OrderID";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@PaymentID", paymentId);
                cmd.Parameters.AddWithValue("@OrderID", orderId);

                int rowsAffected = cmd.ExecuteNonQuery();

                // Show success message
                if (rowsAffected > 0)
                {
                    ShowAlert("Payment Id Updated Sucessfully!!!");
                    
                }
                
            }
        
    }
    LoadOrders();
    Response.Redirect(Request.RawUrl);
    // Ensure the popup remains open after update
    hdnPopupStatus.Value = "open";
}

    private void ShowAlert(string message)
    {
        // Using string concatenation instead of string interpolation
        string script = "alert('" + message + "');";
        ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
    }
}
