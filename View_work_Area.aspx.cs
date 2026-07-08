using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using rumor;

public partial class View_work_Area : System.Web.UI.Page
{
    Class1 getcon = new Class1();
    SqlConnection conn;

    public View_work_Area()
    {
        conn = getcon.connect();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadWorkAllocations();
        }
    }

    private void LoadWorkAllocations()
    {
        if (Session["E_ID"] != null)
        {
            string empId = Session["E_ID"].ToString();
            string query = "SELECT Work_Type, Allocated_Address, Allocated_Date FROM Work_Allocation WHERE Emp_id = @EmpId";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@EmpId", empId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rptWorkAllocations.DataSource = dt;
                    rptWorkAllocations.DataBind();

                   
                }
                else
                {
                    pnlWorkDetails.Visible = false;
                    
                }
            }
        }
        else
        {
            Response.Redirect("Emp_Login.aspx");
        }
    }
}
