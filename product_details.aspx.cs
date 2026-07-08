using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using rumor;

public partial class product_details : System.Web.UI.Page
{
    Class1 getcon = new Class1();
     SqlConnection conn;

     public product_details() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string productId = Request.QueryString["id"];
            string productName = Request.QueryString["name"];
            if (!string.IsNullOrEmpty(productName))
            {
                LoadProductDetails(productName);
            }
        }
    }

    protected void btnAddToCart_Click(object sender, EventArgs e)
    {
        if (Session["userId"] == null)
        {
            Response.Redirect("login.aspx"); // Redirect to login if user is not logged in
            return;
        }

        string userId = Session["userId"].ToString();
        string productId = HiddenProductID.Value;
        string cartId = Guid.NewGuid().ToString(); // Generate a unique Cart ID

        string query = "INSERT INTO SS_customers_Cart_items (Product_Id, User_Id, cart_Id) VALUES (@Product_Id, @User_Id, @Cart_Id)";

        using (SqlCommand cmd = new SqlCommand(query, conn))
        {
            cmd.Parameters.AddWithValue("@Product_Id", productId);
            cmd.Parameters.AddWithValue("@User_Id", userId);
            cmd.Parameters.AddWithValue("@Cart_Id", cartId);

            
            int rowsAffected = cmd.ExecuteNonQuery();
            

            if (rowsAffected > 0)
            {
                     Response.Redirect("User_Cart.aspx");

            }
            else
            {
                ShowAlert("Failed to add product to cart.");
            }
        }
    }

    private void ShowAlert(string message)
    {
        // Using string concatenation instead of string interpolation
        string script = "alert('" + message + "');";
        ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
    }


    // Code-behind for product_details.aspx.cs
    protected void btnBuyNow_Click(object sender, EventArgs e)
    {
        string productId = HiddenProductID.Value; // Instead of Request.QueryString["id"]
        // Get Product ID from query string
        string productName = ProductName.Text;
        string productPrice = ProductPrice.Text.Replace("₹", "").Trim(); // Remove ₹ symbol
        string productImage = ProductImage.ImageUrl; // Get the image URL

        Response.Redirect("checkout_razor.aspx?id=" + Server.UrlEncode(productId) +
                          "&name=" + Server.UrlEncode(productName) +
                          "&price=" + Server.UrlEncode(productPrice) +
                          "&image=" + Server.UrlEncode(productImage));
    }

    private void LoadProductDetails(string productName)
    {
        string query = "SELECT * FROM SS_Products WHERE ProductName = @ProductName";
        using (SqlCommand cmd = new SqlCommand(query, conn))
        {

            cmd.Parameters.AddWithValue("@ProductName", productName);

            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                ProductName.Text = reader["ProductName"].ToString();
                ProductDescription.Text = reader["Description"].ToString();
                ProductPrice.Text = "₹" + Convert.ToDecimal(reader["Price"]).ToString("N2");

                string imagePath = reader["ImagePath"].ToString();
                if (!string.IsNullOrEmpty(imagePath))
                {
                    ProductImage.ImageUrl = "~/UploadedTileImages/" + imagePath;
                }
                else
                {
                    ProductImage.ImageUrl = "images/no-image.png"; // Default image
                }

                ProductWidth.Text = reader["width"].ToString();
                ProductHeight.Text = reader["height"].ToString();
                HiddenProductID.Value = reader["ProductID"].ToString();
            }
        }
    }

}
