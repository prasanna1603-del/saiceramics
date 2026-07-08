using System.Collections.Generic;
using System.Linq;
using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data.SqlClient;
using System.Data;
using rumor;

public partial class send_wrk_photos : System.Web.UI.Page
{
    Class1 getcon = new Class1();
    SqlConnection con;

    public send_wrk_photos() // Constructor
    {
        con = getcon.connect(); // Ensures connection is initialized when object is created
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            latitude.Text = "";
            longitude.Text = "";
        }
    }

    private string GetEmployeeId(string empName)
    {
        if (string.IsNullOrEmpty(empName))
            return null;

        string empId = null;
        string query = "SELECT E_ID FROM SS_Employees WHERE E_Name = @EName";
        using (SqlCommand cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@EName", empName);

            object result = cmd.ExecuteScalar();
            if (result != null)
                empId = result.ToString();
        }

        return empId;
    }

    protected void SubmitButton_Click(object sender, EventArgs e)
    {
        // Retrieve employee details from session
        string empName = Session["E_Name"] as string;
        string empId = GetEmployeeId(empName); // Fetch Emp_id based on session name
        string email = Session["Email"] as string;
        if (string.IsNullOrEmpty(empId))
        {
            lblMessage.Text = "Error: Unable to retrieve employee details. Please log in again.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Visible = true;
            return;
        }

        string areaAddress = areaName.Text.Trim();
        string lat = this.latitude.Text.Trim();
        string lon = this.longitude.Text.Trim();
        string workStage = "In Progress"; // Can be modified as needed
        DateTime uploadedTime = DateTime.Now;

        string imagePath = "";
        if (photoUpload.HasFile)
        {
            string fileName = Path.GetFileName(photoUpload.PostedFile.FileName);
            string folderPath = Server.MapPath("~/LocationUploads/");
            if (!Directory.Exists(folderPath))
            {
                Directory.CreateDirectory(folderPath);
            }
            imagePath = "~/LocationUploads/" + fileName;
            photoUpload.SaveAs(folderPath + fileName);
        }
        string query = "INSERT INTO Location_Details (Emp_id, Emp_name, Emp_Email,Area_address, Latitude, Longitude, Loc_Image_path, Uploaded_Time, Work_Stage) " +
                          "VALUES (@Emp_id, @Emp_name, @Email,@Area_address, @Latitude, @Longitude, @Loc_Image_path, @Uploaded_Time, @Work_Stage)";

        using (SqlCommand cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@Emp_id", empId);
            cmd.Parameters.AddWithValue("@Emp_name", empName);
            cmd.Parameters.AddWithValue("@Area_address", areaAddress);
            cmd.Parameters.AddWithValue("@Latitude", lat);
            cmd.Parameters.AddWithValue("@Longitude", lon);
            cmd.Parameters.AddWithValue("@Loc_Image_path", imagePath);
            cmd.Parameters.AddWithValue("@Uploaded_Time", uploadedTime);
            cmd.Parameters.AddWithValue("@Work_Stage", workStage);
            cmd.Parameters.AddWithValue("@Email", email);


            cmd.ExecuteNonQuery();

        }


        // Show success message
        lblMessage.Text = "Work details uploaded successfully!";
        lblMessage.ForeColor = System.Drawing.Color.Green;
        lblMessage.Visible = true;

        // Clear fields after submission
        // Clear fields after submission
        this.areaName.Text = "";
        this.latitude.Text = "";  // Ensure you're referencing the TextBox control
        this.longitude.Text = "";

    }
}