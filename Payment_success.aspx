<%@ Page Title="" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="Payment_success.aspx.cs" Inherits="Payment_success" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #AA4FD2, #DCA7F3);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            overflow: hidden;
            position: relative;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 10px 30px rgba(0, 0, 0, 0.3);
            text-align: center;
            position: relative;
            overflow: hidden;
            width: 100%;
            max-width: 450px;
            margin-top:310px;
        }
        .container::before, .container::after {
            content: '';
            position: absolute;
            width: 120px;
            height: 120px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            z-index: -1;
        }
        .container::before {
            top: -40px;
            left: -40px;
        }
        .container::after {
            bottom: -40px;
            right: -40px;
        }
        .decorative-shape {
            position: absolute;
            width: 80px;
            height: 80px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            z-index: -2;
            animation: floatAnimation 6s infinite ease-in-out;
        }
        .shape1 { top: 10%; left: 5%; }
        .shape2 { bottom: 15%; right: 10%; }
        .shape3 { top: 50%; left: 50%; transform: translate(-50%, -50%); }
        @keyframes floatAnimation {
            0% { transform: translateY(0); }
            50% { transform: translateY(-15px); }
            100% { transform: translateY(0); }
        }
        h2 {
            color: #fff;
            margin-bottom: 20px;
            font-size: 26px;
            text-transform: uppercase;
            background: linear-gradient(90deg, #CF9FE3, #7B1EA2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        img {
            max-width: 320px;
            margin-bottom: 15px;
            border-radius: 10px;
            transition: transform 0.3s;
        }
        img:hover {
            transform: scale(1.1);
        }
        p {
            color:#8A05C2;
            font-size: 20px;
            font-weight:bold;
            margin: 5px 0;
        }
        .fade-in {
            opacity: 0;
            animation: fadeIn 1s ease-in-out forwards;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @media (max-width: 600px) {
            .container {
                width: 100%;
                padding: 20px;
            }
            h2 {
                font-size: 22px;
            }
            
            p {
                font-size: 20px;
            }
        }
        @media (max-width: 480px) {
            .container {
                width: 100%;
                padding: 20px;
            }
            h2 {
                font-size: 22px;
            }
            
            p {
                font-size: 20px;
            }
        }
        .success-icon {
            width: 60px;
            height: 60px;
            margin: 10px auto;
            background: #28a745;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.2);
        }
        .success-icon::before {
            content: '\2714';
            font-size: 32px;
            color: white;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div class="decorative-shape shape1"></div>
    <div class="decorative-shape shape2"></div>
    <div class="decorative-shape shape3"></div>
    <div class="container fade-in">
     <div class="success-icon"></div>
        <h2>Order Confirmed</h2>
        <img id="productImage" runat="server" />
         <p><strong>Amount:</strong> <asp:Label ID="lblamount" runat="server" /></p>
         <p><strong>Payment Method:</strong> <asp:Label ID="lblPaymentMethod" runat="server" /></p>
       
       
        <asp:Label ID="lblDebug" runat="server" ForeColor="Red"></asp:Label>
    </div>
</asp:Content>

