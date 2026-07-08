using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Net.Mail;
using rumor;

public partial class register : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void registerButton_Click(object sender, EventArgs e)
    {
        // Validate Name
        if (string.IsNullOrEmpty(Text1.Text))
        {
            ShowAlert("Name is required.");
            return;
        }

        // Validate Email
        if (string.IsNullOrEmpty(email.Text))
        {
            ShowAlert("Email is required.");
            return;
        }
        else
        {
            // Regular expression for email format validation
            string emailPattern = @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
            if (!Regex.IsMatch(email.Text, emailPattern))
            {
                ShowAlert("Invalid email format.");
                return;
            }
        }

        // Validate Phone Number (Indian format)
        if (string.IsNullOrEmpty(phone.Text))
        {
            ShowAlert("Phone number is required.");
            return;
        }
        else
        {
            string phonePattern = @"^[6-9][0-9]{9}$";
            if (!Regex.IsMatch(phone.Text, phonePattern))
            {
                ShowAlert("Invalid phone number format. Please enter a valid Indian phone number.");
                return;
            }
        }

        // Validate Username
        if (string.IsNullOrEmpty(username.Text))
        {
            ShowAlert("Username is required.");
            return;
        }

        // Validate Password Length (at least 8 characters)
        if (string.IsNullOrEmpty(password.Text))
        {
            ShowAlert("Password is required.");
            return;
        }
        else
        {
            if (password.Text.Length < 8)
            {
                ShowAlert("Password must be at least 8 characters long.");
                return;
            }
        }

        // Validate Confirm Password (match the Password)
        if (string.IsNullOrEmpty(confirmPassword.Text))
        {
            ShowAlert("Confirm password is required.");
            return;
        }
        else
        {
            if (password.Text != confirmPassword.Text)
            {
                ShowAlert("Passwords do not match.");
                return;
            }
        }

        // If all validations pass, you can proceed with registration logic (e.g., saving user data to the database)
        // Example:
        // SaveUserDataToDatabase();
         // Generate a unique userId
    Guid userId = Guid.NewGuid();

    // Save the profile image if uploaded
    string profileImagePath = null;
    if (profileImage.HasFile)
    {
        // Define folder path
        string folderPath = Server.MapPath("./ProfileImages/");

        // Ensure the folder exists
        if (!System.IO.Directory.Exists(folderPath))
        {
            System.IO.Directory.CreateDirectory(folderPath);
        }

        // Generate a unique file name using the user ID and uploaded file name
        string fileName = String.Format("{0}_{1}", userId, System.IO.Path.GetFileName(profileImage.FileName));

        // Construct the relative path to store in the database
        profileImagePath = String.Format("./ProfileImages/{0}", fileName);

        // Save the file to the server
        profileImage.SaveAs(System.IO.Path.Combine(folderPath, fileName));
    }

    // Database connection and insertion
    Class1 getcon = new Class1();
    SqlConnection con = getcon.connect();

    string query = @"INSERT INTO SS_Customers 
                 (userId, name, email, phone, uname, pwd, dob, ProfilePath) 
                 VALUES (@userId, @Name, @Email, @Phone, @Username, @Password, @DOB, @ProfilePath)";

    SqlCommand cmd = new SqlCommand(query, con);
    cmd.Parameters.AddWithValue("@userId", userId);
    cmd.Parameters.AddWithValue("@Name", Text1.Text);
    cmd.Parameters.AddWithValue("@Email", email.Text);
    cmd.Parameters.AddWithValue("@Phone", phone.Text);
    cmd.Parameters.AddWithValue("@Username", username.Text);
    cmd.Parameters.AddWithValue("@Password", password.Text);
    cmd.Parameters.AddWithValue("@DOB", dob.Text);
    cmd.Parameters.AddWithValue("@ProfilePath", profileImagePath ?? (object)DBNull.Value);

    int rowsAffected = cmd.ExecuteNonQuery();

    // Show success message
    if (rowsAffected > 0)
    {
        ShowAlert("Registration successful!");
        Response.Redirect("login.aspx");
    }
    else
    {
        ShowAlert("Registration failed. Please try again.");
    }

        con.Close();
    
    }
    public static string CreateRandomPassword(int PasswordLength)
    {
        string _allowedChars = "0123456789";
        Random randNum = new Random();
        char[] chars = new char[PasswordLength];
        int allowedCharCount = _allowedChars.Length;
        for (int i = 0; i < PasswordLength; i++)
        {
            chars[i] = _allowedChars[(int)((_allowedChars.Length) * randNum.NextDouble())];
        }
        return new string(chars);
    }
    protected void verifyEmailButton_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(email.Text))
        {
            ShowAlert("Please enter an email address.");
            return;
        }
        string name=Text1.Text;
        string s1 = CreateRandomPassword(5);
        Session["otp"] = s1;
        MailMessage msg = new MailMessage(new MailAddress("noreplymailing22@gmail.com"), new MailAddress(email.Text));
        msg.Subject = "Your Email Verification Otp for Sairam Ceramics App";
        msg.IsBodyHtml = true;
        msg.Body = "Hello "+name+" Public Login OTP is " + s1;
        msg.Body = "Hello "+name+" ,<br><br> Greetings from Sairam Ceramics!<br><br>Your one-time password (OTP) for Email Id Verification is:<br><br> <strong>"+s1+"</strong><br><br>Please use this code within 10 minutes to verify your email address. If you did not request this, please ignore this email.<br><br>Thank you for choosing us!<br><br> Best regards,<br> Sairam Ceramics Team";
            //  msg.Attachments.Add(new Attachment(FileUpload1.PostedFile.InputStream, aa));
        System.Net.NetworkCredential nwcred = new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
        SmtpClient smclient = new SmtpClient();
        smclient.EnableSsl = true;
        smclient.UseDefaultCredentials = false;
        smclient.Credentials = nwcred;
        smclient.Host = "smtp.gmail.com";
        smclient.Port = 587;
        smclient.Send(msg);
        ShowAlert("Mail Send Successfully");

        // Hide Verify Email button and show Verify OTP controls
        verifyEmailButton.Visible = false;
        otpTextBox.Visible = true;
        verifyOtpButton.Visible = true;
    }
    protected void verifyOtpButton_Click(object sender, EventArgs e)
    {
        if (otpTextBox.Text == Session["otp"].ToString())
        {
            ShowAlert("Email verification successful!");

            // Enable the form fields and Register button
            phone.Enabled = true;
            username.Enabled = true;
            password.Enabled = true;
            confirmPassword.Enabled = true;
            dob.Enabled = true;
            registerButton.Enabled = true;

            // Hide OTP verification controls
            otpTextBox.Visible = false;
            verifyOtpButton.Visible = false;
        }
        else
        {
            ShowAlert("Invalid OTP. Please try again.");
        }
    }



    private void ShowAlert(string message)
    {
        // Use ClientScript to inject JavaScript to show the modal and display the error message
        string script = @"
        document.getElementById('errorMessage').innerText = '" + message.Replace("'", "\\'") + @"';
        document.getElementById('errorModal').style.display = 'block';
        
        // Close the modal when the 'x' button is clicked
        document.getElementsByClassName('close')[0].onclick = function() {
            document.getElementById('errorModal').style.display = 'none';
        };
        
        // Close the modal when clicked outside of the modal content
        window.onclick = function(event) {
            if (event.target == document.getElementById('errorModal')) {
                document.getElementById('errorModal').style.display = 'none';
            }
        };
    ";
        ClientScript.RegisterStartupScript(this.GetType(), "showModal", script, true);
    }

        
}