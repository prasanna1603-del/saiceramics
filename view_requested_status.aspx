<%@ Page Title="" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="view_requested_status.aspx.cs" Inherits="view_requested_status" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
body {
    background: linear-gradient(to right, #ff758c, #ff7eb3);
    font-family: 'Poppins', sans-serif;
}

.design-container {
    display: flex;
    flex-wrap: wrap;
    margin-top: 120px;
    justify-content: center;
    gap: 20px;
    padding: 20px;
}

.design-card {
    width: 300px;
    background: rgba(255, 255, 255, 0.95);
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
    padding: 20px;
    text-align: center;
    transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
    position: relative;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    align-items: center;
}

.design-card:hover {
    transform: scale(1.05);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.2);
}

/* Center Image Properly */
/* Image Styling with Border and Centering */
.design-image {
    width: 80%;  /* Adjusted to fit well inside the card */
    height: auto;
    object-fit: contain; /* Ensures full visibility without cropping */
    border-radius: 10px;
    display: block;
    margin: 10px auto; /* Centering */
    padding: 5px;
    background: white;
    margin-left: 130px;
    border: 4px solid transparent;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
    transition: border-color 0.3s ease-in-out, transform 0.3s ease-in-out;
}

/* Border Color Change on Hover */
.design-card:hover .design-image {
    border-color: #ff758c; /* Matches the background theme */
    transform: scale(1.05);
}

/* Super Stylish Username */
.design-card h3 {
    font-size: 22px;
    font-weight: bold;
    background: linear-gradient(to right, #ff758c, #ff7eb3);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    text-transform: uppercase;
    letter-spacing: 1px;
    text-shadow: 2px 2px 8px rgba(255, 117, 140, 0.5);
    margin-top: 10px;
    transition: transform 0.3s ease-in-out;
}

/* Slight Bounce Effect on Hover */
.design-card:hover h3 {
    transform: scale(1.1);
}

/* Elegant Request Date */
.design-card p {
    font-size: 14px;
    color: #555;
    font-style: italic;
    margin-top: 5px;
    font-weight:bold;
    letter-spacing: 0.5px;
    opacity: 0.8;
    transition: opacity 0.3s ease-in-out;
}

/* Fading Effect on Hover */
.design-card:hover p {
    opacity: 1;
}


/* Enhanced Status Styling */
.design-status {
    font-weight: bold;
    color: white;
    padding: 8px 12px;
    border-radius: 20px;
    display: inline-block;
    margin-top: 10px;
    font-size: 14px;
    text-transform: uppercase;
     background: linear-gradient(135deg, #28a745, #218838);
    box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.2);
    animation: bounceIn 0.6s ease-in-out;
}

/* Different Colors for Each Status */
.status-pending {
    background: linear-gradient(to right, #f39c12, #e67e22); /* Orange Gradient */
    box-shadow: 0px 3px 8px rgba(243, 156, 18, 0.5);
}

.status-approved {
    background: linear-gradient(to right, #27ae60, #2ecc71); /* Green Gradient */
    box-shadow: 0px 3px 8px rgba(39, 174, 96, 0.5);
}

.status-rejected {
    background: linear-gradient(to right, #e74c3c, #c0392b); /* Red Gradient */
    box-shadow: 0px 3px 8px rgba(231, 76, 60, 0.5);
}

/* Smooth Entrance Animation */
@keyframes bounceIn {
    from {
        opacity: 0;
        transform: scale(0.8);
    }
    to {
        opacity: 1;
        transform: scale(1);
    }
}

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="design-container">
       <asp:Repeater ID="rptDesigns" runat="server">
    <ItemTemplate>
        <div class="design-card">
           <asp:Image ID="imgDesign" runat="server" ImageUrl='<%# "./RequestedDesign/"+ Eval("CustomizedImagePath") %>' 
               DataImageUrlFormatString="./RequestedDesign/{0}" AlternateText="Design Image" CssClass="design-image" />
            <h3><%# Eval("RequestedUsername") %></h3>
            <p>Requested on: <%# Eval("RequestDate", "{0:MMMM dd, yyyy}") %></p>
            <span class='design-status' <%# GetStatusClass(Eval("Status").ToString()) %>'>
                <%# Eval("Status") %>
            </span>
        </div>
    </ItemTemplate>
</asp:Repeater>

    </div>
   
</asp:Content>
