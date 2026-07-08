<%@ Page Title="View Work Allocation" Language="C#" MasterPageFile="./Employee_MasterPage.master" AutoEventWireup="true" CodeFile="View_work_Area.aspx.cs" Inherits="View_work_Area" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Container */
        .work-container {
            max-width: 800px;
            margin: 180px auto;
            padding: 20px;
            position: relative;
            background: #e3f2fd; /* Light blue background */
            border-radius: 15px;
            box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }

/* Decorative Work Icons */
.shape {
    position: absolute;
    font-size: 80px; /* Increased icon size */
    opacity: 0.9;
    color: rgba(0, 123, 255, 0.7); /* Blue with transparency */
    text-shadow: 3px 3px 5px rgba(0, 0, 0, 0.3); /* Adds a soft shadow */
}

/* Gear (⚙️) Shape */
.shape1 {
    top: 60px;
    left: 30px;
    animation: float 4s infinite ease-in-out;
    color: #ff5733; /* Red-Orange */
}

/* Wrench (🔧) Shape */
.shape2 {
    bottom: 30px;
    right: 40px;
    animation: float 5s infinite ease-in-out;
    color: #28a745; /* Green */
}

/* Checkmark (✔️) Shape */
.shape3 {
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    animation: float 6s infinite ease-in-out;
    color: #ffc107; /* Yellow */
}

/* Floating Animation */
@keyframes float {
    0% { transform: translateY(0px); }
    50% { transform: translateY(15px); } /* Increased floating effect */
    100% { transform: translateY(0px); }
}
 .table-title {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            color: #fff;
            padding: 10px 20px;
            background: linear-gradient(130deg, #8e24aa, #6a1b9a);
            border-radius: 12px;
            display: inline-block;
            text-transform: uppercase;
            letter-spacing: 2px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            position: relative;
            overflow: hidden;
            animation: fadeIn 1s ease-in-out;
        }

        .table-title::before {
            content: '';
            position: absolute;
            width: 50px;
            height: 50px;
            background: rgba(255, 255, 255, 0.2);
            top: -10px;
            left: -10px;
            border-radius: 50%;
            transition: 0.5s ease-in-out;
        }

        .table-title:hover::before {
            width: 120%;
            height: 120%;
            transform: rotate(30deg);
            opacity: 0.9;
        }

        @keyframes fadeIn {
            from {
                transform: translateY(-10px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        @-webkit-keyframes fadeIn {
            from {
                -webkit-transform: translateY(-10px);
                -webkit-opacity: 0;
            }
            to {
                -webkit-transform: translateY(0);
                -webkit-opacity: 1;
            }
        }

        /* Work Card */
.work-card {
    background: rgba(255, 255, 255, 0.3); /* Semi-transparent background */
    border-radius: 10px;
    padding: 20px;
    margin: 20px 10px 30px 10px;
    max-width: 5000px;
    box-shadow: 3px 3px 10px rgba(0, 0, 0, 0.15);
    position: relative;
    opacity: 0;
    transform: translateY(20px);
    animation: fadeIn 0.8s ease-in-out forwards;
    backdrop-filter: blur(10px); /* Optional: adds a blur effect */
}

/* Delayed animations for each card */
.work-card:nth-child(1) { animation-delay: 0.2s; }
.work-card:nth-child(2) { animation-delay: 0.4s; }
.work-card:nth-child(3) { animation-delay: 0.6s; }

/* Fade-in animation */
@keyframes fadeIn {
    0% { opacity: 0; transform: translateY(20px); }
    100% { opacity: 1; transform: translateY(0); }
}


        /* Header */
        .work-header {
            font-size: 20px;
            font-weight: bold;
            color: #007bff;
        }

        /* Work Details */
        .work-details {
            font-size: 14px;
            color: #444;
        }

        /* Hover Effect */
        .work-card:hover {
            background: #f1f8ff;
            transform: scale(1.02);
            transition: all 0.3s ease-in-out;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <div class="work-container">
    <center><h2 class="table-title">Employee Work Allocation Details</h2></center>
    <br />
       <!-- Decorative Work Icons -->
    <div class="shape shape1"><i class="fa fa-cog"></i></div>  <!-- Gear -->
<div class="shape shape2"><i class="fa fa-wrench"></i></div>  <!-- Wrench -->
<div class="shape shape3"><i class="fa fa-check"></i></div>  <!-- Checkmark -->


        <asp:Panel ID="pnlWorkDetails" runat="server">
            <asp:Repeater ID="rptWorkAllocations" runat="server">
                <ItemTemplate>
                    <div class="work-card">
                        <p class="work-header">Work Type: <%# Eval("Work_Type") %></p>
                        <p class="work-details"><strong>Address:</strong> <%# Eval("Allocated_Address") %></p>
                        <p class="work-details"><strong>Allocated Date:</strong> <%# Eval("Allocated_Date", "{0:dd-MM-yyyy}") %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </asp:Panel>
    </div>
</asp:Content>
