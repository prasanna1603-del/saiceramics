using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using rumor;

public partial class checkout_razor : System.Web.UI.Page
{
    Class1 getcon = new Class1();
    SqlConnection conn;

    public checkout_razor() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            if (Request.QueryString["name"] != null)
            {
                HiddenProductID.Value = Request.QueryString["id"];
                lblProductName.Text = Request.QueryString["name"];
                lblUnitPrice.Text = Request.QueryString["price"];
                imgProduct.ImageUrl = Request.QueryString["image"];
                txtQuantity.Text = "1";
                UpdateTotalAmount(); // Ensure total is set initially
            }
        }
    }

    protected void txtQuantity_TextChanged(object sender, EventArgs e)
    {
        UpdateTotalAmount();
    }

    private void UpdateTotalAmount()
    {
        int quantity = int.TryParse(txtQuantity.Text, out quantity) ? quantity : 1;
        decimal price = decimal.TryParse(lblUnitPrice.Text, out price) ? price : 0;
        lblTotalAmount.Text = (quantity * price).ToString("0.00");
    }

    protected void btnPay_Click(object sender, EventArgs e)
    {
        string paymentMethod = ddlPaymentMethod.SelectedValue;
        string quantity = txtQuantity.Text;
        string address = txtShippingAddress.Text;
        string mobile = txtMobileNumber.Text;
        string imageUrl = imgProduct.ImageUrl;
        string totalAmount = lblTotalAmount.Text;
        string shipAddress = txtShippingAddress.Text;
        string shipMob = txtMobileNumber.Text;

        // Validate shipping details
        if (string.IsNullOrEmpty(address) || string.IsNullOrEmpty(mobile))
        {
            Response.Write("<script>alert('Please enter shipping details.');</script>");
            return;
        }

        // Retrieve user details from session
        // Retrieve user details from session
        string userId = Session["userId"] != null ? Session["userId"].ToString() : "";
        string username = Session["username"] != null ? Session["username"].ToString() : "";
        string userEmail = Session["email"] != null ? Session["email"].ToString() : "";
        string userPhone = Session["phone"] != null ? Session["phone"].ToString() : "";

        if (string.IsNullOrEmpty(userId) || string.IsNullOrEmpty(userEmail))
        {
            Response.Write("<script>alert('Session expired. Please log in again.');</script>");
            return;
        }

        // Generate a unique order ID
        Guid orderId = Guid.NewGuid();
        string status = (paymentMethod == "COD") ? "Pending" : "Paid";
        string paymentId = ""; // Empty for COD, will be updated for online payments
        string ostatus = "Ordered";
        DateTime dateOfPurchase = DateTime.Now;


        string query = "INSERT INTO SS_Orders (order_id, ProductID, ProductName, Price, Quantity, Totalprice, " +
                       "UserName, UserEmailId, UserPhnNO,Shipping_Address,Shipping_mobNo, ProImagePath, DateofPurchase, Status, Payment_Mode,Payment_Id,Order_Status) " +
                       "VALUES (@order_id, @ProductID, @ProductName, @Price, @Quantity, @Totalprice, " +
                       "@UserName, @UserEmailId, @UserPhnNO,@Shipping_Address,@Shipping_mobNo, @ProImagePath, @DateofPurchase, @Status, @Payment_Mode,@Payment_Id,@ostatus)";

        using (SqlCommand cmd = new SqlCommand(query, conn))
        {
            cmd.Parameters.AddWithValue("@order_id", orderId);
            cmd.Parameters.AddWithValue("@ProductID", HiddenProductID.Value);
            cmd.Parameters.AddWithValue("@ProductName", lblProductName.Text);
            cmd.Parameters.AddWithValue("@Price", lblUnitPrice.Text);
            cmd.Parameters.AddWithValue("@Quantity", quantity);
            cmd.Parameters.AddWithValue("@Totalprice", totalAmount);
            cmd.Parameters.AddWithValue("@UserName", username);
            cmd.Parameters.AddWithValue("@UserEmailId", userEmail);
            cmd.Parameters.AddWithValue("@UserPhnNO", userPhone);
            cmd.Parameters.AddWithValue("@Shipping_Address", shipAddress);
            cmd.Parameters.AddWithValue("@Shipping_mobNo", shipMob);
            cmd.Parameters.AddWithValue("@ProImagePath", imageUrl);
            cmd.Parameters.AddWithValue("@DateofPurchase", dateOfPurchase);
            cmd.Parameters.AddWithValue("@Status", status);
            cmd.Parameters.AddWithValue("@Payment_Mode", paymentMethod);
            cmd.Parameters.AddWithValue("@Payment_Id", paymentId);
            cmd.Parameters.AddWithValue("@ostatus", ostatus);

            cmd.ExecuteNonQuery();
        }
        string redirectUrl = "Payment_success.aspx?paymentMethod=" + paymentMethod +
                             "&quantity=" + quantity + "&price=" + totalAmount +"&order_id=" + orderId + 
                             "&image=" + Uri.EscapeDataString(imageUrl);

        if (paymentMethod == "COD")
        {
            // Redirect to success page for COD
            Response.Redirect(redirectUrl);
        }
        else if (paymentMethod == "Online Payment")
        {
            // Razorpay Payment Processing
            string razorpayKey = "rzp_test_K9MBEFMUL4TLy6";
            string razorpayAmount = (Convert.ToDecimal(totalAmount) * 100).ToString(); // Convert to paise

            string script = "var options = {" +
            "\"key\": \"" + razorpayKey + "\"," +
            "\"amount\": " + razorpayAmount + "," +
            "\"currency\": \"INR\"," +
            "\"name\": \"Sairam Ceramics\"," +
            "\"description\": \"Payment for " + lblProductName.Text + "\"," +
            "\"image\": \"" + imageUrl + "\"," +
            "\"handler\": function (response) {" +
             "alert('Payment Successful! Payment ID: ' + response.razorpay_payment_id);" +
             "window.location.href = 'Payment_success.aspx?paymentMethod=" + paymentMethod +
            "&quantity=" + quantity + "&price=" + totalAmount +
            "&image=" + Uri.EscapeDataString(imageUrl) +
            "&paymentId=' + encodeURIComponent(response.razorpay_payment_id) + '&order_id=" + orderId + "';"
            +
            "}," +
            "\"theme\": { \"color\": \"#3399cc\" }" +
            "};" +
            "var rzp = new Razorpay(options);" +
            "rzp.open();";

            ClientScript.RegisterStartupScript(this.GetType(), "razorpayScript", script, true);
        }
        else if (paymentMethod == "RazorPay Link")
        {
            // Use Razorpay Payment Link
            string razorpayMeLink = "https://razorpay.me/@sstradersmdu";
            Response.Redirect(razorpayMeLink);
        }
    }
}