<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Sairam Ceramics</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;500&family=Work+Sans:wght@300;500;700&display=swap" rel="stylesheet">

    <!-- FontAwesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <!-- Bootstrap 4 CDN -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
    <!-- Custom Styles -->
    /* Importing Google Fonts */
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&family=Roboto:wght@300;400;500&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Quicksand:wght@400;500&family=Work+Sans:wght@300;500;700&display=swap');

/* Basic Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
    background: no-repeat center center fixed;
    background-size: cover;
    height: 100%;
}

/* Login Section */
.login-section, .register-section {
    height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    margin:30px auto;
}


.login-box, .register-box {
    background-color: white;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    width: 180%;
    max-width: 530px;
    padding: 40px;
    border-radius: 12px;
    text-align: center;
    transform: translateY(100px);
    opacity: 0;
    animation: slideUp 0.6s ease-in-out forwards;
}

@keyframes slideUp {
    0% {
        opacity: 0;
        transform: translateY(100px);
    }
    100% {
        opacity: 1;
        transform: translateY(0);
    }
}

h2 {
    font-family: 'Work Sans', sans-serif;
    font-weight: 600;
    color: #6F047B;
    font-size: 2.2em;
}

/* Form Inputs */
.form-group {
    position: relative;
    margin-bottom: 25px;
}

.form-group input {
    padding: 12px 40px;
    width: 100%;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-size: 16px;
    transition: all 0.3s ease-in-out;
}

.form-group input:focus {
    outline: none;
    border-color: #ff7e5f;
    box-shadow: 0 0 10px rgba(255, 126, 95, 0.6);
}

.form-group i {
    position: absolute;
    left: 12px;
    top: 50%;
    transform: translateY(-50%);
    color: #6F047B;
    font-size: 18px;
}
/* The Modal (background) */
.modal {
    display: none; /* Hidden by default */
    position: fixed;
    z-index: 1; /* Sit on top */
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    overflow: auto;
    background-color: rgb(0,0,0); /* Fallback color */
    background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
    padding-top: 60px;
}

/* Modal Content */
.modal-content {
    background-color: #fefefe;
    margin: 5% auto;
    padding: 20px;
    border: 1px solid #888;
    width: 80%; /* Could be more or less, depending on screen size */
}

/* The Close Button */
.close {
    color: #aaa;
    float: right;
    font-size: 28px;
    font-weight: bold;
}

.close:hover,
.close:focus {
    color: black;
    text-decoration: none;
    cursor: pointer;
}

#message {
    font-size: 18px;
    color: #f44336;
    font-weight: bold;
}


/* Button hover effects - Flip and transform */
.btn-primary {
    background-color: #fff;
    border-color: #000000;
    font-weight: 600;
    font-size: 16px;
    color:#7F119D;
    padding: 15px;
    border-radius: 8px;
    position: relative;
    overflow: hidden;
    transition: transform 0.5s ease-in-out;
}

.btn-primary:hover {
    transform: scale(1.1) rotateY(15deg);
}

.btn-primary:before {
    content: '';
    position: absolute;
    top: 50%;
    left: 50%;
    width: 300%;
    height: 300%;
    background-color: #fff;
    transition: width 0.4s ease, height 0.4s ease;
    border-radius: 50%;
    transform: translate(-50%, -50%);
}

.btn-primary:hover:before {
    width: 0;
    height: 0;
}

.btn-primary:hover {
    color: #fff;
     background-color: #6F047B;
}

.text-center a {
    color: #6F047B;
    font-weight: bold;
    transition: color 0.3s ease;
}

.text-center a:hover {
    color: #ff7e5f;
}

/* Scroll to Top Button */
.scroll-to-top {
    position: fixed;
    right: 30px;
    bottom: 30px;
    background-color: #ff7e5f;
    color: white;
    padding: 10px 15px;
    border-radius: 50%;
    display: none;
    z-index: 1000;
}

.scroll-to-top:hover {
    background-color: #feb47b;
}

.scroll-to-top i {
    font-size: 20px;
}

/* Responsive Styles */
@media (max-width: 768px) {
    .login-box {
        width: 90%;
        padding: 25px;
    }

    .login-section {
        background: linear-gradient(to top, #feb47b, #ff7e5f);
    }
}

</style>
    
</head>

<body style="background-image: url('images/back1.jpg'); height: 5px; background-position: center;">
    
    <!-- Login Section -->
    <section class="login-section ">
        <div class="login-box">
        <img class="img-fluid" src="images/slogo.jpg" alt="Sairam Ceramics Logo" style=" width:200px; height:200px"/>
            <h2 class="text-center mb-4">Login</h2>
            <form id="loginForm" runat="server" method="post">
                <!-- Username -->
                <div class="form-group">
                    <i class="fas fa-user"></i>
                    <asp:TextBox ID="username" runat="server" CssClass="form-control" placeholder="Username" Required="true" />
                </div>
                <!-- Password -->
                <div class="form-group">
                    <i class="fas fa-lock"></i>
                    <asp:TextBox ID="password" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password" Required="true" />
                </div>
                <!-- Submit Button -->
                <asp:Button ID="loginButton" runat="server" 
                    CssClass="btn btn-primary btn-block" Text="Login" onclick="loginButton_Click" />
            </form>
            <p class="text-center mt-3">
                Don't have an account? <a href="register.aspx">Register</a>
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
