<%@ Page Title="" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="checkout_razor.aspx.cs" Inherits="checkout_razor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
       <style>
       /* Stylish Ethnic Background with a Pattern */
body {
    font-family: "Poppins", sans-serif;
    background: linear-gradient(120deg, #F2E6FF, #8A2BE2); /* Soft Lavender to Royal Purple */
    background-image: url('https://www.transparenttextures.com/patterns/inspiration-geometry.png'); /* Subtle Order & Payment Pattern */
    background-size: cover;
    background-attachment: fixed;
    text-align: center;
    padding: 20px;
    animation: fadeIn 1s ease-in-out;
}

/* Centered Container with Glassmorphism */
.container {
    background: rgba(255, 255, 255, 0.15); /* Light Glass Effect */
    backdrop-filter: blur(10px);
    padding: 25px;
    border-radius: 15px;
    width: 90%;
    max-width: 600px;
    margin: auto;
    margin-top:150px;
    box-shadow: 0px 10px 30px rgba(138, 43, 226, 0.3);
    transform: scale(0.95);
    animation: slideIn 0.5s forwards;
}

/* Heading Styles */
h2, h3 {
    font-size: 22px;
    color: #3D155F; /* Rich Dark Purple */
    font-weight: bold;
    margin-bottom: 15px;
}

/* Stylish Label */
.lbltext {
    font-size: 20px;
    font-weight: bold;
    color: #4A148C;
    text-align: center;
    display: block;
    margin-bottom: 5px;
}
.price-container {
    display: flex;
    justify-content: center; /* Center the labels horizontally */
    align-items: center; /* Align them vertically */
    gap: 15px; /* Add spacing between labels */
    margin-bottom: 10px;
    margin-top:10px;
}

.lblprice {
    font-size: 18px;
    font-weight: bold;
    color: #4A148C;
    text-align: left;
    display: inline-block; /* Ensure inline display */
    margin-bottom: 5px;
}

.lblship {
    font-size: 18px;
    font-weight: bold;
    color: #4A148C;
    text-align: left;
    display: block;
    margin-bottom: 5px;
}

/* Product Image Styling */
.product-image {
    width: 200px;
    height: auto;
    transition: transform 0.3s;
    border-radius: 10px;
}
.product-image:hover {
    transform: scale(1.1);
}

/* Quantity Buttons */
.quantity-container {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-top: 15px;
}
.quantity-btn {
    background: linear-gradient(135deg, #6A1B9A, #9C27B0); /* Gradient Purple */
    color: white;
    border: none;
    cursor: pointer;
    font-size: 20px;
    transition: 0.3s;
    border-radius: 50%; /* Make it a perfect circle */
    width: 40px;
    height: 40px; /* Ensure equal width and height */
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0px 5px 10px rgba(0, 0, 0, 0.2); /* Add subtle depth */
}

.quantity-btn:hover {
    background: #7B1FA2;
    transform: scale(1.1);
}

.quantity-input {
    width: 50px;
    text-align: center;
    font-size: 18px;
    margin: 0 10px;
    padding: 8px;
    border: 2px solid #9C27B0;
    border-radius: 8px;
}

/* Input & Select Fields */
input, select, .addrinput {
    width: 85%;
    padding: 12px;
    margin: 10px;
    border: 2px solid #7E57C2;
    border-radius: 8px;
    font-size: 16px;
    background: rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(5px);
    color: #3D155F;
    font-weight: bold;
}
input::placeholder, select::placeholder, .addrinput::placeholder {
    color: #5E35B1;
}



/* Animations */
@keyframes fadeIn {
    from { opacity: 0; }
    to { opacity: 1; }
}
@keyframes slideIn {
    from { transform: translateY(30px); }
    to { transform: translateY(0); }
}

/* Responsive Design */
@media (max-width: 768px) {
    .container {
        width: 95%;
        padding: 20px;
    }
    h2, h3 {
        font-size: 20px;
    }
    .quantity-btn {
        width: 40px;
        height: 20px;
        padding-bottom: 45px;
        align-items: center;
        justify-content: center;
        
    }
    input, select, .addrinput {
        width: 100%;
    }
}
.button-container {
    display: flex;
    justify-content: center;
    gap: 15px; /* Spacing between buttons */
    margin-top: 20px;
    flex-wrap: wrap; /* Ensures responsiveness */
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

        <div class="container">
        <div class="price-container">
            <asp:Label ID="lblProduct" runat="server" CssClass="lbltext" Text="Payment for:"></asp:Label>
            <asp:Label ID="lblProductName" runat="server" CssClass="lbltext"></asp:Label>
            </div>
            
    <asp:HiddenField ID="HiddenProductID" runat="server" />
            <asp:Image ID="imgProduct" runat="server" CssClass="product-image" />
            <br/>
            <div class="price-container">
            <asp:Label ID="lblPrice" runat="server" CssClass="lbltext" Text="Price per piece : ₹"></asp:Label>
            <asp:Label ID="lblUnitPrice" runat="server" CssClass="lblprice"></asp:Label>
              </div>
              <div class="quantity-container">
                <asp:Label ID="lblQuantity" runat="server" CssClass="lbltext" Text="Quantity"></asp:Label>
                <asp:Button ID="btnDecrease" runat="server" CssClass="quantity-btn" Text="-" OnClientClick="decreaseQuantity(); return false;" />
                <asp:TextBox ID="txtQuantity" runat="server" CssClass="quantity-input" Text="1" AutoPostBack="true" OnTextChanged="txtQuantity_TextChanged"></asp:TextBox>
                <asp:Button ID="btnIncrease" runat="server" CssClass="quantity-btn" Text="+" OnClientClick="increaseQuantity(); return false;" />
            </div>
            <div class="price-container">
            <asp:Label ID="lblTotal" runat="server" CssClass="lbltext" Text="Total Amount: ₹"></asp:Label>
            <asp:Label ID="lblTotalAmount" runat="server" CssClass="lblprice"></asp:Label>
            </div>

            <h3 class="lblship">Shipping Details</h3>
            <asp:TextBox ID="txtShippingAddress" runat="server" CssClass="addrinput" placeholder="Enter Shipping Address " TextMode="MultiLine" Rows="3"></asp:TextBox>
            <asp:TextBox ID="txtMobileNumber" runat="server" CssClass="addrinput" placeholder="Enter Mobile Number"></asp:TextBox>

            <h3 class="lblship">Select Payment Method</h3>
            <asp:DropDownList ID="ddlPaymentMethod" runat="server">
                <asp:ListItem Value="Online Payment">Online Payment</asp:ListItem>
                <asp:ListItem Value="COD">Cash on Delivery</asp:ListItem>
                <asp:ListItem Value="RazorPay Link">Use Link</asp:ListItem>
            </asp:DropDownList>

            <br/><br/>
            <asp:Button ID="btnPay" runat="server" CssClass="btn-primary" Text="Pay Now" OnClick="btnPay_Click" />
        </div>
    

    <script>
        // Function to get ASP.NET control values properly
        function getElement(id) {
            return document.getElementById('<%= txtQuantity.ClientID %>');

        }
        // Function to get ASP.NET control values properly
        function updateTotal() {
            var quantityInput = document.getElementById('<%= txtQuantity.ClientID %>');
            var totalAmountLabel = document.getElementById('<%= lblTotalAmount.ClientID %>');
            var unitPriceLabel = document.getElementById('<%= lblUnitPrice.ClientID %>');

            var unitPrice = parseFloat(unitPriceLabel.innerText.replace(/₹|,/g, "")) || 0;
            var quantity = parseInt(quantityInput.value) || 1;

            var totalAmount = unitPrice * quantity;
            totalAmountLabel.innerText = "₹" + totalAmount.toFixed(2); // Ensure 2 decimal places
        }

        function increaseQuantity() {
            var quantityInput = document.getElementById('<%= txtQuantity.ClientID %>');
            quantityInput.value = parseInt(quantityInput.value) + 1;
            updateTotal();
        }

        function decreaseQuantity() {
            var quantityInput = document.getElementById('<%= txtQuantity.ClientID %>');
            if (parseInt(quantityInput.value) > 1) {
                quantityInput.value = parseInt(quantityInput.value) - 1;
                updateTotal();
            }
        }

        // Attach event listener for real-time updates
        window.onload = function () {
            var quantityInput = document.getElementById('<%= txtQuantity.ClientID %>');
            quantityInput.addEventListener("input", updateTotal);
            updateTotal(); // Ensure correct initial total
        };
        // Function to update the button text based on payment method selection
        function updateButtonText() {
            var paymentMethod = document.getElementById('<%= ddlPaymentMethod.ClientID %>').value;
            var btnPay = document.getElementById('<%= btnPay.ClientID %>');

            if (paymentMethod === "cod") {
                btnPay.value = "Confirm Order";  // Change button text for COD
            } else {
                btnPay.value = "Pay Now";  // Default text for online payment
            }
        }

        // Attach event listener for dropdown change
        window.onload = function () {
            var ddlPaymentMethod = document.getElementById('<%= ddlPaymentMethod.ClientID %>');
            ddlPaymentMethod.addEventListener("change", updateButtonText);

            // Initial button text update based on default selection
            updateButtonText();
        };



    </script>

</asp:Content>

