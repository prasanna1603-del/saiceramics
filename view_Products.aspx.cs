using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using rumor;

public partial class view_Products : System.Web.UI.Page
{
    Class1 getcon = new Class1();
     SqlConnection conn;

     public view_Products() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadProducts();
        }
    }
    private void LoadProducts()
    {
        string query = "SELECT ProductID, ProductName, Description, Price, ImagePath, Stock, Tile_Type FROM SS_Products";
            SqlCommand cmd = new SqlCommand(query, conn);

            try
            {

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ProductRepeater.DataSource = dt;
                ProductRepeater.DataBind();
            }
            catch (Exception ex)
            {
                // Log the error and show a message
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        
    }

    protected string GetImageUrl(object imagePath)
    {
        string defaultImagePath = "./UploadedTileImages/default.jpg";

        if (imagePath == null || string.IsNullOrEmpty(imagePath.ToString()))
        {
            return ResolveUrl(defaultImagePath);
        }

        string rawPath = imagePath.ToString();
        string resolvedPath;

        if (rawPath.StartsWith("./") || rawPath.StartsWith("/"))
        {
            resolvedPath = ResolveUrl(rawPath);
        }
        else
        {
            resolvedPath = ResolveUrl("./UploadedTileImages/" + rawPath);
        }

        // Log or inspect the resolved path
        Response.Write("<script>console.log('Resolved Path: +resolvedPath+');</script>");

        return resolvedPath;
    }



}