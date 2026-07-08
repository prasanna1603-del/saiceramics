using System;
using System.Data;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using rumor;

public partial class search : System.Web.UI.Page
{
    Class1 getcon = new Class1();
    SqlConnection con;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            con = getcon.connect();
            LoadTileTypes();
            LoadProducts();
        }
    }
    protected string GetImageUrl(object imagePath)
    {
        string defaultImagePath = "~/UploadedTileImages/default.jpg";

        if (imagePath == null || string.IsNullOrEmpty(imagePath.ToString()))
        {
            return ResolveUrl(defaultImagePath);
        }

        string rawPath = imagePath.ToString();
        string resolvedPath;

        if (rawPath.StartsWith("~/") || rawPath.StartsWith("/"))
        {
            resolvedPath = ResolveUrl(rawPath);
        }
        else
        {
            resolvedPath = ResolveUrl("~/UploadedTileImages/" + rawPath);
        }

        // Log or inspect the resolved path
        Response.Write("<script>console.log('Resolved Path: +resolvedPath+');</script>");

        return resolvedPath;
    }

    private void LoadTileTypes()
    {
        using (SqlConnection con = getcon.connect())
        {
            string query = "SELECT DISTINCT Tile_Type FROM SS_Products";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                SqlDataReader reader = cmd.ExecuteReader();
                ddlTileType.Items.Add(new ListItem("All", ""));

                while (reader.Read())
                {
                    ddlTileType.Items.Add(new ListItem(reader["Tile_Type"].ToString(), reader["Tile_Type"].ToString()));
                }
                reader.Close();
            }
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        LoadProducts();
    }
    private void LoadProducts()
    {
        string searchKeyword = txtSearch.Text.Trim();
        string tileType = ddlTileType.SelectedValue;
        
        using (SqlConnection con = getcon.connect())
        {
            string query;

            if (string.IsNullOrEmpty(searchKeyword) && string.IsNullOrEmpty(tileType))
            {
                // ✅ Show only one product per tile type by default
                query = @"
            WITH ProductRanked AS (
                SELECT *, ROW_NUMBER() OVER (PARTITION BY Tile_Type ORDER BY NEWID()) AS Rank
                FROM SS_Products
            )
            SELECT * FROM ProductRanked WHERE Rank = 1;";
            }
            else
            {
                // ✅ Show all matching products on search
                query = @"
            SELECT * FROM SS_Products 
            WHERE (ProductName LIKE @SearchKeyword OR Tile_Type LIKE @SearchKeyword)";

                if (!string.IsNullOrEmpty(tileType))
                {
                    query += " AND Tile_Type = @TileType";
                }
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@SearchKeyword", "%" + searchKeyword + "%");
                 if (!string.IsNullOrEmpty(tileType))
                {
                    cmd.Parameters.AddWithValue("@TileType", tileType);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptProducts.DataSource = dt;
                rptProducts.DataBind();
            }
        }
    }

}
