using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Net.Mail;
using System.Net;
using rumor;

public partial class Payment_success : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string paymentId = Request.QueryString["paymentId"];
            string orderId = Request.QueryString["order_id"];
            string prices = Request.QueryString["price"];
            string paymentMethod = Request.QueryString["paymentMethod"];
            string productImageUrl = Request.QueryString["image"];
            string userEmail = GetUserEmail(orderId); // Fetch the user's email from the database

            // Display details on the page
            lblamount.Text = prices;
            lblPaymentMethod.Text = paymentMethod;
            
            productImage.Src = productImageUrl;

            if (!string.IsNullOrEmpty(paymentId) && !string.IsNullOrEmpty(orderId))
            {
                Class1 getcon = new Class1();
                using (SqlConnection conn = getcon.connect())
                {
                    string updateQuery = "UPDATE SS_Orders SET Payment_Id = @Payment_Id WHERE order_id = @order_id";

                    using (SqlCommand cmd = new SqlCommand(updateQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@Payment_Id", paymentId);
                        cmd.Parameters.AddWithValue("@order_id", orderId);
                        cmd.ExecuteNonQuery();
                    }
                }

                // Send email confirmation to the user
                if (!string.IsNullOrEmpty(userEmail))
                {
                    SendEmail(userEmail, orderId, paymentId, prices, paymentMethod);
                }
            }
        }
    }

    // Function to fetch user email from database based on order_id
    private string GetUserEmail(string orderId)
    {
        string email = "";
        Class1 getcon = new Class1();
        using (SqlConnection conn = getcon.connect())
        {
            string query = "SELECT UserEmailId FROM SS_Orders WHERE order_id = @order_id";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@order_id", orderId);
                object result = cmd.ExecuteScalar();
                if (result != null)
                {
                    email = result.ToString();
                }
            }
        }
        return email;
    }

    // Function to send an email
    private void SendEmail(string userEmail, string orderId, string paymentId, string prices, string paymentMethod)
    {
        try
        {
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("noreplymailing22@gmail.com"); // Replace with your email
            mail.To.Add(userEmail);
            mail.Subject = "Order Successfull";
            mail.IsBodyHtml = true;

            // Email body with order details
            mail.Body = string.Format(@"
    <h2>Ordered Successfully!</h2>
    <p><strong>Order ID:</strong> {0}</p>
    <p><strong>Payment ID:</strong> {1}</p>
    <p><strong>Amount Paid:</strong> {2}</p>
    <p><strong>Payment Method:</strong> {3}</p>
    <p>Thank you for your purchase!</p>
", orderId, paymentId, prices, paymentMethod);


            // SMTP Configuration (Use your SMTP details)
            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587); // Replace with your SMTP server
            smtp.Credentials = new NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk"); // Update with your credentials
            smtp.EnableSsl = true;

            smtp.Send(mail);
        }
        catch (Exception ex)
        {
            Debug.WriteLine("Email Error: " + ex.Message);
        }
    }
}
