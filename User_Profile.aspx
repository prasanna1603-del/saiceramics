<%@ Page Title="User Profile" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="User_Profile.aspx.cs" Inherits="User_Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Merriweather:wght@300;400;700&family=Playfair+Display:wght@700&display=swap');

/* General Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Merriweather', serif;
}

body {
    background: url('https://www.transparenttextures.com/patterns/cubes.png'); /* Tile pattern */
    background-color: #ede7f6; /* Light violet background */
    color: #4a148c; /* Deep violet text */
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* Profile Container */
.profile-container {
    width: 90%;
    max-width: 800px;
    background: #f3e5f5;
    border-radius: 15px;
    box-shadow: 0 12px 30px rgba(74, 20, 140, 0.25);
    padding: 35px;
    border: 3px solid #7b1fa2; /* Dark violet border */
    position: relative;
    animation: fadeIn 0.6s ease-in-out;
    margin-top: 350px;
}

/* Profile Header */
.profile-header {
    text-align: center;
    font-size: 2.2rem;
    font-weight: 700;
    color: #6a1b9a;
    position: relative;
    margin-bottom: 20px;
}

.profile-header::after {
    content: "";
    display: block;
    width: 120px;
    height: 5px;
    background: linear-gradient(to right, #7b1fa2, #4a148c);
    margin: 12px auto 0;
    border-radius: 3px;
}

/* New h2 Styling */
h2 {
    text-align: center;
    font-size: 2.5rem;
    font-family: 'Playfair Display', serif;
    color: #6a1b9a;
    letter-spacing: 2px;
    text-transform: uppercase;
    text-shadow: 3px 3px 6px rgba(74, 20, 140, 0.3);
    background: linear-gradient(to right, #7b1fa2, #4a148c);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    margin-bottom: 15px;
}

/* Profile Card */
.profile-card {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    background: linear-gradient(135deg, #ede7f6, #d1c4e9);
    border-radius: 12px;
    position: relative;
    border: 2px solid #7b1fa2;
}

/* Profile Picture */
.profile-picture {
    flex: 1;
    text-align: center;
}

.profile-picture img {
    width: 240px;
    height: 240px;
    border-radius: 20px;
    border: 5px solid #7b1fa2;
    transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
}

.profile-picture img:hover {
    transform: scale(1.1);
    box-shadow: 0 0 20px rgba(123, 31, 162, 0.8);
}

/* Profile Details */
.profile-details {
    flex: 2;
    padding-left: 20px;
}

.profile-details h3 {
    font-size: 1.8rem;
    text-transform: uppercase;
    color: #6a1b9a;
    font-weight: 700;
}

.profile-details p {
    font-size: 1rem;
    font-style:bold;
    color: #4a148c;
    display: flex;
    align-items: center;
    margin: 10px 0;
    font-weight: bold;
}

.profile-details p i {
    margin-right: 10px;
    color: #7b1fa2;
}

/* Innovative Buttons */
.action-btn {
    display: inline-block;
    width: 80%;
    padding: 12px;
    font-size: 1.2rem;
    text-align: center;
    color: #fff;
    background: linear-gradient(135deg, #6a1b9a, #4a148c);
    border: none;
    border-radius: 10px;
    margin-top: 15px;
    cursor: pointer;
    transition: all 0.3s ease-in-out;
    position: relative;
    font-weight: bold;
    text-transform: uppercase;
    box-shadow: 0 4px 10px rgba(74, 20, 140, 0.2);
}

.action-btn:hover {
    background: linear-gradient(135deg, #7b1fa2, #6a1b9a);
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(123, 31, 162, 0.5);
}

/* Edit Profile Section */
.edit-section {
    display: none;
    margin-top: 30px;
    padding: 25px;
    background: #ede7f6;
    border-radius: 10px;
    border: 2px solid #7b1fa2;
    animation: slideIn 0.5s ease-in-out;
}

/* Animations */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateX(-30px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}


.form-control {
    width: 100%;
    padding: 12px 15px;
    font-size: 1.1rem;
    border: 2px solid #7a1ea1; /* Dark violet border */
    border-radius: 8px;
    background: linear-gradient(135deg, #f3e5f5, #e1bee7); /* Soft violet gradient */
    color: #4a148c; /* Deep violet text */
    box-shadow: 0 4px 10px rgba(122, 30, 161, 0.2); /* Light glow effect */
    transition: all 0.3s ease-in-out;
    outline: none;
}

.form-control::placeholder {
    color: #8e44ad; /* Stylish placeholder color */
    opacity: 0.7;
}

.form-control:focus {
    border-color: #9c27b0; /* Vibrant focus color */
    background: linear-gradient(135deg, #e1bee7, #ba68c8); /* Active gradient */
    box-shadow: 0 0 15px rgba(156, 39, 176, 0.6); /* Glowing effect */
    transform: scale(1.03);
}

.form-control:hover {
    box-shadow: 0 6px 15px rgba(122, 30, 161, 0.3);
}
@media screen and (max-width: 768px) {
    body {
        height: auto; /* Allow scrolling on small screens */
        padding: 20px;
    }

    .profile-container {
        width: 95%;
        padding: 20px;
        margin-top: 160px; /* Adjusted margin for smaller screens */
    }

    .profile-header {
        font-size: 1.8rem; /* Reduce header size */
    }

    h2 {
        font-size: 2rem; /* Reduce size slightly */
    }

    .profile-card {
        flex-direction: column; /* Stack elements on small screens */
        text-align: center;
    }

    .profile-picture img {
        width: 180px;
        height: 180px;
        border-radius: 15px;
        margin-bottom: 15px; /* Spacing between image and details */
    }

    .profile-details {
        padding-left: 0; /* Remove padding for mobile */
    }

    .profile-details h3 {
        font-size: 1.5rem;
    }

    .profile-details p {
        font-size: 0.9rem;
    }

    .action-btn {
        width: 100%; /* Full width buttons for mobile */
        font-size: 1rem;
        padding: 10px;
    }

    .form-control {
        font-size: 1rem;
        padding: 10px;
    }
}

@media screen and (max-width: 480px) {
    .profile-container {
        padding: 15px;
        margin-top:160px;
    }

    .profile-header {
        font-size: 1.6rem;
    }

    h2 {
        font-size: 1.8rem;
    }

    .profile-picture img {
        width: 150px;
        height: 150px;
    }

    .profile-details h3 {
        font-size: 1.3rem;
    }

    .profile-details p {
        font-size: 0.85rem;
    }

    .action-btn {
        font-size: 0.9rem;
        padding: 8px;
    }

    .form-control {
        font-size: 0.9rem;
        padding: 8px;
    }
}

    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="profile-container">
        <div class="profile-header">
            <h2>User Profile</h2>
        </div>

        <div class="profile-card">
            <div class="profile-picture">
                <img src="<%= ResolveUrl(Session["profilePath"].ToString()) %>" alt="Profile Picture" />
            </div>
            <div class="profile-details">
                <h3><%= Session["rname"] %></h3>

                <!-- User Profile Details -->
                <p>Email: <%= Session["email"] %></p>
                <p>Phone: <%= Session["phone"] %></p>
                <p>Date of Birth: <%= Session["dob"] %></p>

                <!-- Edit Profile Button -->
                <asp:Button ID="btnEdit" runat="server" Text="Edit Profile" OnClick="btnEdit_Click" CssClass="action-btn" />
                
                <!-- Button to View Cart Items or Orders -->
                <asp:Button ID="btnViewCart" runat="server" Text="View Cart Items" OnClick="btnViewCart_Click" CssClass="action-btn" />
                <asp:Button ID="btnViewOrders" runat="server" Text="View Your Orders" OnClick="btnViewOrders_Click" CssClass="action-btn" />
                <asp:Button ID="btnViewdesigns" runat="server" Text="View Requested Designs" OnClick="btnViewdesigns_Click" CssClass="action-btn" />
            </div>
        </div>

        <!-- Edit Profile Form Section -->
        <div class="edit-section" id="editSection" runat="server">
            <h3>Edit Your Profile</h3>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:TextBox ID="txtDob" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:Button ID="btnSave" runat="server" Text="Save Changes" OnClick="btnSave_Click" CssClass="action-btn" />
        </div>
    </div>
</asp:Content>
