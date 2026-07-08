<%@ Page Title="" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="User_Cart.aspx.cs" Inherits="User_Cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
  /* General Styles */
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #f9f9f9, #e0e0e0);
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
}

/* Cart Container */
.cart-container {
    width: 90%;
    max-width: 800px;
    margin: 180px;
    background: white;
    border-radius: 15px;
    padding: 20px;
    box-shadow: 0px 10px 30px rgba(0, 0, 0, 0.15);
    animation: fadeIn 1s ease-in-out;
    position: relative;
    overflow: hidden;
}

/* Cart Items */
.cart-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 15px;
    border-bottom: 2px solid #eee;
    flex-wrap: wrap;
    gap: 10px;
}

/* Product Image */
.cart-item img {
    width: 80px;
    height: 80px;
    border-radius: 10px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease-in-out;
}

/* Product Info */
.cart-item .info {
    flex-grow: 1;
    padding-left: 10px;
}

.cart-item h3 {
    font-size: 18px;
    color: #333;
    margin: 0;
}

.cart-item p {
    font-size: 16px;
    color: #555;
}

.cart-item .price {
    font-size: 18px;
    font-weight: bold;
    color: #e63946;
}

/* Buttons */
.remove-btn, .checkout-btn {
    background: linear-gradient(135deg, #28a745, #218838);
    color: white;
    padding: 10px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
    font-size: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    min-width: 15px;
}

.remove-btn {
    background: linear-gradient(135deg, #ff4d4d, #cc0000);
}

.checkout-btn:hover, .remove-btn:hover {
    transform: scale(1.05);
    box-shadow: 0px 8px 15px rgba(0, 0, 0, 0.2);
}

/* Responsive Design */
@media (max-width: 768px) {
    .cart-container {
        width: 95%;
        margin: 150px auto;
        padding: 15px;
    }

    .cart-item {
        flex-direction: row;
        align-items: center;
        text-align: center;
        padding: 10px;
    }

    .cart-item img {
        width: 100px;
        height: 100px;
    }

    .cart-item .info {
        padding-left: 10px;
    }

    .cart-item h3 {
        font-size: 16px;
    }

    .cart-item .price {
        font-size: 16px;
    }

    .remove-btn, .checkout-btn {
        width: 20%;
      
        font-size: 14px;
        padding: 10px;
    }
}

@media (max-width: 480px) {
    .cart-container {
        width: 100%;
        margin: 230px auto;
        padding: 10px;
    }

    .cart-item img {
        width: 80px;
        height: 80px;
    }

    .cart-item h3 {
        font-size: 14px;
    }

    .cart-item .price {
        font-size: 14px;
    }

    .remove-btn, .checkout-btn {
        font-size: 12px;
        padding: 1px;
    }
}

/* Fade-in animation */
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

        
        h2 {
    font-size: 2.1rem; /* Large and bold */
    font-weight: 700;
    color: #fff;
    text-align: center;
    text-transform: uppercase;
    background: linear-gradient(135deg, #007bff, #6610f2);
    padding: 15px 25px;
    border-radius: 12px;
    display: inline-block;
    box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.3);
    letter-spacing: 2px;
    position: relative;
    overflow: hidden;
    animation: fadeInDown 1s ease-in-out;
    
}

/* Adding a glowing effect */
h2::before {
    content: '';
    position: absolute;
    top: 50%;
    left: 50%;
    width: 150%;
    height: 150%;
    background: radial-gradient(circle, rgba(255, 255, 255, 0.3) 10%, transparent 70%);
    transform: translate(-50%, -50%) scale(0);
    transition: transform 0.5s ease-in-out;
    border-radius: 50%;
}

h2:hover::before {
    transform: translate(-50%, -50%) scale(1);
    opacity: 0;
}

/* Add a cool underline effect */
h2::after {
    content: '';
    width: 100px;
    height: 4px;
    background: #ffcc00;
    position: absolute;
    bottom: -8px;
    left: 50%;
    transform: translateX(-50%);
    border-radius: 5px;
    animation: bounce 2s infinite;
}

/* Bounce Animation */
@keyframes bounce {
    0%, 100% { transform: translateX(-50%) translateY(0); }
    50% { transform: translateX(-50%) translateY(-5px); }
}

/* Fade-in animation */
@keyframes fadeInDown {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

        
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="cart-container">
        <center><h2>Your Shopping Cart 🛒</h2></center>
        
        <asp:Repeater ID="CartRepeater" runat="server">
            <ItemTemplate>
                <div class="cart-item">
               
                <img src='<%# "./UploadedTileImages/"+(Eval("ImagePath").ToString()) %>' alt="Product Image" />
                    <div class="info">
                        <h3><%# Eval("ProductName") %></h3>
                        <p class="price">₹<%# Eval("Price") %></p>
                    </div>
                    <asp:LinkButton ID="btnCheckout" runat="server" CssClass="checkout-btn" 
    CommandArgument='<%# Eval("cart_Id") %>' OnClick="btnCheckout_Click">
    <i class="fas fa-shopping-cart"></i>
</asp:LinkButton>

<asp:LinkButton ID="btnRemove" runat="server" CssClass="remove-btn" 
    CommandArgument='<%# Eval("cart_Id") %>' OnClick="btnRemove_Click">
    <i class="fas fa-trash-alt"></i>
</asp:LinkButton>
   </div>
            </ItemTemplate>
        </asp:Repeater>    </div>
</asp:Content>
