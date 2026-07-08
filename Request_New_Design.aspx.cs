using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data.SqlClient;
using System.Text.RegularExpressions; // Add this line
using rumor;

public partial class Request_New_Design : System.Web.UI.Page
{
     Class1 getcon = new Class1();
     SqlConnection conn;

     public Request_New_Design() // Constructor
    {
        conn = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadTileImages();
        }
    }


protected void btnRequestDesign_Click(object sender, EventArgs e)
{
    if (Session["userId"] != null && Session["name"] != null && Session["email"] != null && Session["phone"] != null)
    {
        // Retrieve user details from session
        string userId = Session["userId"].ToString();
        string username = Session["name"].ToString();
        string userEmail = Session["email"].ToString();
        string phoneNo = Session["phone"].ToString();
        
        // Generate a unique DesignID
        Guid designID = Guid.NewGuid(); // Unique identifier for the design
        
        // Folder path for storing the image
        string uploadFolder = Server.MapPath("./RequestedDesign/");
        string fileName = designID.ToString() + ".png"; // Image name as DesignID
        string filePath = Path.Combine(uploadFolder, fileName);
        string dbFilePath =  fileName;

        // Ensure the directory exists
        if (!Directory.Exists(uploadFolder))
        {
            Directory.CreateDirectory(uploadFolder);
        }

        // Convert Base64 image data to bytes and save to server
        // Convert Base64 image data to bytes and save to server
        string base64Image = hfMergedImage.Value;

        // Ensure base64Image is not empty or null
        if (string.IsNullOrEmpty(base64Image))
        {
            lblMessage.Text = "Image data is missing. Please try again.";
            return;
        }

        // Clean up the Base64 string
        if (base64Image.Contains(","))
        {
            base64Image = base64Image.Split(',')[1]; // Extract only the Base64 part
        }

        try
        {
            // Remove prefix if present
            base64Image = Regex.Replace(base64Image, @"^data:image\/[a-zA-Z]+;base64,", "").Trim();
            base64Image = base64Image.Replace(" ", "+"); // Fix padding issues

            byte[] imageBytes = Convert.FromBase64String(base64Image);
            File.WriteAllBytes(filePath, imageBytes);

            lblMessage.Text = "File successfully saved!";
        }
        catch (FormatException ex)
        {
            lblMessage.Text = "Error: Invalid image format. Please try again. " + ex.Message;
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error saving image: " + ex.Message;
        }


        // Insert data into the database

        Class1 getcon = new Class1();
        
        using (SqlConnection con = getcon.connect())
        {
            string query = "INSERT INTO New_Requested_Design (DesignID, RequestedUserID, CustomizedImagePath, RequestDate, RequestedUsername, RequestedUserEmail, Status, PhoneNo) " +
                           "VALUES (@DesignID, @RequestedUserID, @CustomizedImagePath, @RequestDate, @RequestedUsername, @RequestedUserEmail, 'Requested', @PhoneNo)";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@DesignID", designID);
                cmd.Parameters.AddWithValue("@RequestedUserID", userId);
                cmd.Parameters.AddWithValue("@CustomizedImagePath", dbFilePath);
                cmd.Parameters.AddWithValue("@RequestDate", DateTime.Now);
                cmd.Parameters.AddWithValue("@RequestedUsername", username);
                cmd.Parameters.AddWithValue("@RequestedUserEmail", userEmail);
                cmd.Parameters.AddWithValue("@PhoneNo", phoneNo);

                cmd.ExecuteNonQuery();
               
            }
        }

        lblMessage.Text = "Design request submitted successfully!";
    }
    else
    {
        lblMessage.Text = "User session expired. Please log in again.";
    }
}


    private void LoadTileImages()
    {
        string tileFolderPath = Server.MapPath("./UploadedTileImages/");

        if (Directory.Exists(tileFolderPath))
        {
            string[] imageFiles = Directory.GetFiles(tileFolderPath, "*.*");

            foreach (string file in imageFiles)
            {
                string fileName = Path.GetFileName(file);
                string imageUrl = ResolveUrl("./UploadedTileImages/" + fileName);
                ddlTileSelector.Items.Add(new ListItem(fileName, imageUrl));
            }

            if (ddlTileSelector.Items.Count > 0)
            {
                hfTileImageUrl.Value = ddlTileSelector.Items[0].Value;
            }
        }
    }

    protected void ddlTileSelector_SelectedIndexChanged(object sender, EventArgs e)
    {
        hfTileImageUrl.Value = ddlTileSelector.SelectedValue;
    }
}