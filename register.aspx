<%@ Page Language="C#" AutoEventWireup="true" CodeFile="register.aspx.cs" Inherits="register" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Sairam Ceramics</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">

    <!-- FontAwesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Custom Styles -->
    <link rel="stylesheet" href="css2/custom.css">
    <style>
    /* Button Styling */
    .verifyEmailButton,
    .verifyOtpButton {
        background: linear-gradient(45deg, #007bff, #00c6ff);
        color: #fff;
        border: none;
        border-radius: 30px;
        padding: 10px 20px;
        font-size: 14px;
        font-weight: bold;
        letter-spacing: 1px;
        cursor: pointer;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        transition: transform 0.2s, background 0.3s ease, box-shadow 0.3s ease;
    }

    /* Hover Effect */
    .verifyEmailButton:hover,
    .verifyOtpButton:hover {
        background: linear-gradient(45deg, #00c6ff, #007bff);
        color: #000;
        transform: translateY(-3px);
        box-shadow: 0 8px 12px rgba(0, 0, 0, 0.2);
    }

    /* Active State Effect */
    .verifyEmailButton:active,
    .verifyOtpButton:active {
        transform: translateY(2px);
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.15);
    }

    /* Focus Effect */
    .verifyEmailButton:focus,
    .verifyOtpButton:focus {
        outline: none;
        box-shadow: 0 0 8px 2px rgba(0, 123, 255, 0.75);
    }

    /* Button Placement */
    .verifyEmailButton,
    .verifyOtpButton {
        display: inline-block;
        margin: 5px;
        text-align: center;
    }
</style>

</head>

<body style="background-image: url('images/back1.jpg'); height: 100%; background-position: center;">

    <!-- Registration Section -->
    <section class="register-section">
        <div class="register-box">
            <img class="img-fluid" src="images/slogo.jpg" alt="Sairam Ceramics Logo" style=" width:130px; height:100px" />
            <h2 class="text-center mb-4">Create an Account</h2>
            <form id="registerForm" runat="server">
                <!-- Username -->
                <div class="form-group">
                    <i class="fas fa-user"></i>
                    <asp:TextBox ID="Text1" runat="server" CssClass="form-control" Placeholder="Your Name" required="true" />
                </div>
               <div class="form-group">
                    <i class="fas fa-envelope"></i>
                    <asp:TextBox ID="email" runat="server" CssClass="form-control" Placeholder="Email Address" TextMode="Email" required="true" />
                </div>
                <div class="email-verification-group">
                    <asp:Button ID="verifyEmailButton" runat="server" CssClass="verifyEmailButton" Text="Verify Email" OnClick="verifyEmailButton_Click" />
                    
                    <asp:TextBox ID="otpTextBox" runat="server" CssClass="form-control mt-2" Placeholder="🔑Enter OTP" Visible="false" />
                    <asp:Button ID="verifyOtpButton" runat="server" CssClass="verifyOtpButton" Text="Verify OTP" OnClick="verifyOtpButton_Click" Visible="false" />
               
                </div>

                 <!-- Phone Number -->
                <div class="form-group">
                    <i class="fas fa-phone"></i>
                    <asp:TextBox ID="phone" runat="server" CssClass="form-control" Placeholder="Phone Number" required="true" Enabled="false" />
                </div>
                <!-- Username -->
                <div class="form-group">
                    <i class="fas fa-user"></i>
                    <asp:TextBox ID="username" runat="server" CssClass="form-control" Placeholder="Choose a username" required="true" Enabled="false"/>
                </div>
                <!-- Password -->
                <div class="form-group">
                    <i class="fas fa-lock"></i>
                    <asp:TextBox ID="password" runat="server" CssClass="form-control" Placeholder="Create a password" TextMode="Password" required="true" Enabled="false" />
                </div>
                <!-- Confirm Password -->
                <div class="form-group">
                    <i class="fas fa-lock"></i>
                    <asp:TextBox ID="confirmPassword" runat="server" CssClass="form-control" Placeholder="Confirm Password" TextMode="Password" required="true" Enabled="false"/>
                </div>
                
                <!-- Date of Birth -->
                <div class="form-group">
                    <i class="fas fa-calendar"></i>
                    <asp:TextBox ID="dob" runat="server" CssClass="form-control" Placeholder="Date of Birth (DD/MM/YYYY)" required="true" TextMode="Date" Enabled="false" />
                </div>
                <!-- Profile Image -->
                <div class="form-group">
                   
                    <asp:FileUpload ID="profileImage" runat="server" Placeholder="Upload Profile Image" CssClass="form-control" />
                </div>

                <!-- Submit Button -->
                <asp:Button ID="registerButton" runat="server" CssClass="reglogButton btn-block" 
                    Text="Register" onclick="registerButton_Click" Enabled="false" />
                   <!-- Custom Modal for Error Message -->
                        <div id="errorModal" class="modal">
                            <div class="modal-content">
                                <span class="close">&times;</span>
                                <p id="errorMessage"></p>
                            </div>
                        </div>

            </form>
            <p class="text-center mt-3">
                Already have an account? <a href="login.aspx">Login</a>
            </p>
        </div>
    </section>

    <a href="#" class="scroll-to-top dmtop global-radius"><i class="fa fa-angle-up"></i></a>

    <!-- Bootstrap JS, jQuery, and Custom JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script src="js2/custom.js"></script>
</body>
</html>
