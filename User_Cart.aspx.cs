using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using rumor;

public partial class User_Cart : System.Web.UI.Page
{
    Class1 getcon = new Class1();
    SqlConnection conn;

    public User_Cart()
    {
        conn = getcon.connect(); // Initialize the database connection
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["userId"] == null)
        {
            Response.Redirect("login.aspx"); // Redirect if user is not logged in
            return;
        }

        if (!IsPostBack)
        {
            LoadCartItems();
        }
    }

    private void LoadCartItems()
    {
        string userId = Session["userId"].ToString();
        string query = "SELECT c.cart_Id, p.ProductName, p.Price, p.ImagePath FROM SS_customers_Cart_items c INNER JOIN SS_Products p ON c.Product_Id = p.ProductID WHERE c.User_Id = @UserId";

        using (SqlCommand cmd = new SqlCommand(query, conn))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                CartRepeater.DataSource = dt;
                CartRepeater.DataBind();
            }
            else
            {
                CartRepeater.DataSource = null;
                CartRepeater.DataBind();
            }
        }
    }

    protected void btnRemove_Click(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string cartId = btn.CommandArgument;

        string query = "DELETE FROM SS_customers_Cart_items WHERE cart_Id = @CartId";
        using (SqlCommand cmd = new SqlCommand(query, conn))
        {
            cmd.Parameters.AddWithValue("@CartId", cartId);
            
            cmd.ExecuteNonQuery();
            
        }

        LoadCartItems(); // Refresh cart
    }

    protected void btnCheckout_Click(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string cartId = btn.CommandArgument; // Get the specific cart_Id

        string query = "SELECT c.cart_Id, p.ProductID, p.ProductName, p.Price, p.ImagePath FROM SS_customers_Cart_items c INNER JOIN SS_Products p ON c.Product_Id = p.ProductID WHERE c.cart_Id = @CartId";

        using (SqlCommand cmd = new SqlCommand(query, conn))
        {
            cmd.Parameters.AddWithValue("@CartId", cartId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0]; // Get only the selected product

                string productId = Server.UrlEncode(row["ProductID"].ToString());
                string productName = Server.UrlEncode(row["ProductName"].ToString());
                string productPrice = Server.UrlEncode(row["Price"].ToString());
                string productImage = Server.UrlEncode((row["ImagePath"].ToString()));

                // Corrected concatenation method
                string urlParams = "id=" + productId + "&name=" + productName + "&price=" + productPrice + "&image=" + productImage;
                Response.Redirect("checkout_razor.aspx?" + urlParams);
            }
            else
            {
                Response.Write("<script>alert('Item not found in cart!');</script>");
            }
        }
    }


}
