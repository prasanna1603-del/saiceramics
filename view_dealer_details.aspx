<%@ Page Title="View Dealer Details" Language="C#" MasterPageFile="./Employee_MasterPage.master" AutoEventWireup="true" CodeFile="view_dealer_details.aspx.cs" Inherits="view_dealer_details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Styling for the card-based layout */
        .animated-title {
            text-align: center;
            color: #333;
            font-size: 3rem;
            font-weight: bold;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.3);
            letter-spacing: 2px;
            margin: 20px 0;
            animation: fadeIn 2s ease-in-out, slideIn 1.5s ease-in-out;
            position: relative;
        }

        @keyframes fadeIn {
            0% {
                opacity: 0;
            }
            100% {
                opacity: 1;
            }
        }

        @keyframes slideIn {
            0% {
                transform: translateY(-20px);
            }
            100% {
                transform: translateY(0);
            }
        }

        .dealer-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            margin-top: 20px;
        }

        .dealer-card {
            width: 300px;
            padding: 20px;
            background: linear-gradient(135deg, #DCB4EB, #8A17B7);
            border-radius: 20px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            animation: fadeIn 0.5s ease;
        }

        .dealer-card:hover {
            transform: scale(1.05);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
        }

        .dealer-card h3 {
            font-size: 1.5rem;
            color: #fff;
            margin-bottom: 10px;
        }

        .dealer-card p {
            font-size: 1rem;
            color: #fff;
            margin-bottom: 5px;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<br /><br /><br /><br /><br /><br />
    <h1 class="animated-title">Dealers Info</h1>

    <div class="dealer-container" id="dealerContainer" runat="server">
        <!-- Cards will be rendered here dynamically -->
    </div>

    
</asp:Content>
