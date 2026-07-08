<%@ Page Title="Product Details" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="product_details.aspx.cs" Inherits="product_details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <style>
    /* General Styles */
    body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
    margin: 0;
    padding: 0;
}
/* Centered Product Details Card with Light White-Purple Gradient */
.product-details {
    background: linear-gradient(135deg, #faf5ff, #f0e6ff); /* Light White-Purple Gradient */
    border-radius: 20px; /* Soft Rounded Edges */
    box-shadow: 0px 15px 40px rgba(136, 77, 167, 0.3); /* Soft Glow Effect */
    padding: 30px;
    width: 90%;
    max-width: 600px;
    text-align: center;
    transition: transform 0.3s, box-shadow 0.3s;
    animation: fadeIn 0.8s ease-in-out;
    margin: 200px auto; /* Centering */
    border: 2px solid #d8b8ff; /* Subtle Ethnic Border */
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
}

/* Centering on all screen sizes */
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh; /* Full Viewport Height */
    width: 100%;
    padding: 20px;
}

/* Hover Effect - Elevation & Glow */
.product-details:hover {
    transform: translateY(-8px);
    box-shadow: 0px 20px 50px rgba(136, 77, 167, 0.4);
}

/* Text Styling for Enhanced Readability */
.product-details h2 {
    font-size: 1.8rem;
    font-weight: bold;
    color: #6a189a; /* Elegant Deep Purple */
    text-transform: uppercase;
    margin-bottom: 15px;
}

.product-details p {
    font-size: 1.2rem;
    color: #7d3c98; /* Elegant Purple */
    line-height: 1.6;
}

/* Responsive Design for Mobile & Laptop */
@media (max-width: 768px) {
    .product-details {
        width: 95%;
        padding: 20px;
        margin: 200px auto;
        border-radius: 15px;
    }
}

@media (max-width: 480px) {
    .product-details {
        width: 100%;
        padding: 15px;
        margin: 200px auto;
        border-radius: 10px;
    }

    .product-details h2 {
        font-size: 1.5rem;
    }

    .product-details p {
        font-size: 1rem;
    }
}

/* Fade In Animation */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(10px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Image Styling */
.detail-image {
    width: 100%;
    max-width: 450px;
    border-radius: 12px;
    transition: transform 0.3s ease-in-out;
}
.detail-image:hover {
    transform: scale(1.08);
}

/* Labels */
.product-name {
    font-size: 1.8rem;
    text-transform: uppercase;
    color: #2c3e50;
    margin-bottom: 10px;
    font-weight: 700;
}
.product-description {
    font-size: 18px;
    color: #555;
    margin: 10px 0;
}
.product-price {
    font-size: 24px;
    color: #e63946;
    font-weight: bold;
    margin: 5px 0;
}

/* Calculator Sections */
.calculator-section {
    background: #ffffff;
    border-radius: 12px;
    padding: 20px;
    margin-top: 20px;
    box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.1);
    transition: all 0.3s;
}
.calculator-section:hover {
    transform: translateY(-3px);
}

/* Inputs */
.numinput {
    width: 10px;
    padding: 12px;
    margin: 10px 0;
    border-radius: 8px;
    border: 2px solid #ddd;
    font-size: 16px;
    transition: all 0.3s;
}
.numinput:focus {
    border-color: #3498db;
    outline: none;
    box-shadow: 0px 0px 10px rgba(52, 152, 219, 0.5);
}

/* Buttons */
.calbon {
    background: linear-gradient(135deg, #007bff, #0056b3);
    color: white;
    padding: 14px 24px;
    border: none;
    border-radius: 8px;
    font-size: 18px;
    cursor: pointer;
    transition: all 0.3s;
    width: 50%;
}
.calbon:hover {
    transform: scale(1.05);
    box-shadow: 0px 10px 20px rgba(0, 123, 255, 0.3);
}

/* Button Wrapper to Align Side by Side */
.button-container {
    display: flex;
    justify-content: center;
    gap: 15px; /* Spacing between buttons */
    margin-top: 20px;
    flex-wrap: wrap; /* Ensures responsiveness */
}

/* General Button Styling */
.add-to-cart, .buy-now {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    font-size: 18px;
    font-weight: bold;
    color: #fff;
    padding: 12px 25px;
    border: none;
    border-radius: 50px;
    cursor: pointer;
    text-transform: uppercase;
    transition: all 0.3s ease-in-out;
    position: relative;
    overflow: hidden;
}

/* Add to Cart Button */
.add-to-cart {
    background: linear-gradient(135deg, #28a745, #218838);
    box-shadow: 0px 4px 15px rgba(40, 167, 69, 0.3);
}
.add-to-cart::before {
    content: "🛒"; /* Shopping Cart Icon */
    font-size: 20px;
}
.add-to-cart:hover {
    transform: scale(1.1);
    box-shadow: 0px 12px 25px rgba(40, 167, 69, 0.5);
}
.add-to-cart:active {
    transform: scale(0.95);
}

/* Buy Now Button */
.buy-now {
    background: linear-gradient(135deg, #ff6347, #c0392b);
    box-shadow: 0px 4px 15px rgba(255, 99, 71, 0.3);
}
.buy-now::before {
    content: "⚡"; /* Lightning Icon */
    font-size: 20px;
}
.buy-now:hover {
    transform: scale(1.1);
    box-shadow: 0px 12px 25px rgba(255, 99, 71, 0.5);
}
.buy-now:active {
    transform: scale(0.95);
}

/* Button Ripple Effect */
.add-to-cart::after, .buy-now::after {
    content: "";
    position: absolute;
    width: 300%;
    height: 300%;
    background: rgba(255, 255, 255, 0.2);
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%) scale(0);
    border-radius: 50%;
    transition: transform 0.5s ease-out;
}
.add-to-cart:active::after, .buy-now:active::after {
    transform: translate(-50%, -50%) scale(1);
}

/* Animated Output Display */
.result {
    font-size: 20px;
    font-weight: bold;
    color: #2c3e50;
    opacity: 0;
    transform: scale(0.9);
    transition: all 0.5s;
}
.show-result {
    opacity: 1;
    transform: scale(1);
}

/* Responsive Design */
@media screen and (max-width: 768px) {
    .product-details {
        width: 95%;
    }
    input[type="number"] {
        width: 100%;
    }
    button {
        width: 100%;
    }
}

/* Animations */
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

/* Stylish Heading for Bulk Quantity Calculator */
.bulk-quantity-heading {
    font-size: 28px;
    font-weight: bold;
    text-transform: uppercase;
    letter-spacing: 1.5px;
    background: linear-gradient(135deg, #5a189a, #71168A); /* Ethnic Purple Gradient */
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    text-align: center;
    padding: 10px 0;
    margin: 10px;
    text-shadow: 2px 2px 10px rgba(90, 24, 154, 0.2); /* Soft Glow Effect */
}


/* Stylish Label Design */
.estimated-delivery-label {
    font-size: 20px;
    font-weight: bold;
    color: #5a189a; /* Rich Purple Shade */
    background: linear-gradient(135deg, #f0e6ff, #d1a3ff); /* Light Purple Gradient */
    padding: 10px 15px;
    border-radius: 10px;
    display: inline-block; /* Keeps the label inline but styled */
    box-shadow: 0px 5px 15px rgba(90, 24, 154, 0.2); /* Soft Glow */
    text-transform: uppercase;
    letter-spacing: 1px;
    margin-bottom: 10px;
}

   


    </style>
    <script>
        function calculateQuantity() {
    let roomWidth = parseFloat(document.getElementById("roomWidth").value);
    let roomHeight = parseFloat(document.getElementById("roomHeight").value);
    let tileWidthElem = document.getElementById("<%= ProductWidth.ClientID %>");
    let tileHeightElem = document.getElementById("<%= ProductHeight.ClientID %>");

    if (!tileWidthElem || !tileHeightElem) {
        alert("Tile width and height data is missing. Please try again later.");
        return;
    }

    let tileWidth = parseFloat(tileWidthElem.innerText.trim());
    let tileHeight = parseFloat(tileHeightElem.innerText.trim());

    if (isNaN(roomWidth) || isNaN(roomHeight) || isNaN(tileWidth) || isNaN(tileHeight)) {
        alert("Please enter valid values.");
        return;
    }

    let roomArea = roomWidth * roomHeight;
    let tileArea = (tileWidth / 100) * (tileHeight / 100); // Convert cm to meters
    let requiredTiles = Math.ceil(roomArea / tileArea);

    let resultElement = document.getElementById("requiredTiles");
    resultElement.innerText = "Estimated Tiles Needed: " + requiredTiles;
    resultElement.classList.add("show-result"); // Add animation class
}

function calculateTotalCost() {
    let productPriceElement = document.getElementById("<%= ProductPrice.ClientID %>");
    let deliveryChargeElement = document.getElementById("deliveryCharge");
    let requiredTilesElement = document.getElementById("requiredTiles");
    let resultElement = document.getElementById("totalCost");

    if (!productPriceElement || !deliveryChargeElement || !requiredTilesElement || !resultElement) {
        alert("Some elements are missing in the DOM. Please check.");
        return;
    }

    // Extract numeric values safely
    let productPriceText = productPriceElement.innerText.replace(/[^\d.]/g, ''); // Removes non-numeric characters
    let deliveryChargeText = deliveryChargeElement.value.replace(/[^\d.]/g, '');
    let tilesNeededMatch = requiredTilesElement.innerText.match(/\d+/);
    
    let productPrice = parseFloat(productPriceText);
    let deliveryCharge = parseFloat(deliveryChargeText);
    let tilesNeeded = tilesNeededMatch ? parseInt(tilesNeededMatch[0]) : 0;

    // Validation
    if (isNaN(productPrice) || isNaN(deliveryCharge) || tilesNeeded <= 0) {
        alert("Please calculate quantity first or check values.");
        return;
    }

    let totalCost = (tilesNeeded * productPrice) + deliveryCharge;
    resultElement.innerText = "Total Cost: ₹" + totalCost.toFixed(2);
    resultElement.classList.add("show-result"); // Add animation class
}


    </script>
</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="product-details">
    <asp:HiddenField ID="HiddenProductID" runat="server" />
    <asp:Label ID="ProductName" runat="server" CssClass="product-name" /><br />
        <asp:Image ID="ProductImage" runat="server" CssClass="detail-image" />
<br /><br />
        <asp:Label ID="ProductDescription" runat="server" CssClass="product-description" /><br />
        <asp:Label ID="ProductPrice" runat="server" CssClass="product-price" /><br />
        <h3 class="bulk-quantity-heading">Width (cm): <asp:Label ID="ProductWidth" runat="server" CssClass="product-dimension" /></h3>
        <h3 class="bulk-quantity-heading">Height (cm): <asp:Label ID="ProductHeight" runat="server" CssClass="product-dimension" /></h3>

        <br />

        <!-- Bulk Quantity Calculator -->
        <div class="bulk-calculator">
            <h3 class="bulk-quantity-heading">Bulk Quantity Calculator</h3>
            <label class="estimated-delivery-label">Room Width (in meters):</label>
            <input type="text" id="roomWidth"  class="numinput" placeholder="Enter width in meters"  />
            <label class="estimated-delivery-label">Room Height (in meters):</label>
            <input type="text" id="roomHeight"  class="numinput" placeholder="Enter height in meters" />
            <br />
            <button type="button" class="calbon"  onclick="calculateQuantity()">Calculate Quantity</button>
            <h4 id="requiredTiles"></h4>
        </div>

        <!-- Cost Estimator -->
        <div class="cost-estimator">
            <h3 class="bulk-quantity-heading">Cost Estimator</h3>
            <label class="estimated-delivery-label">Estimated Delivery Charge (₹):</label>
            <input type="number" id="deliveryCharge" class="numinput" step="10" value="0" />
            <br />
            <button type="button" class="calbon"  onclick="calculateTotalCost()">Calculate Total Cost</button>
            <h4 id="totalCost"></h4>
        </div>

        <br />
        <div class="button-container">
        <asp:Button ID="btnAddToCart" runat="server" CssClass="add-to-cart" Text="🛒 Add to Cart" OnClick="btnAddToCart_Click" />
        <asp:Button ID="btnBuyNow" runat="server" CssClass="buy-now" Text="⚡Checkout" OnClick="btnBuyNow_Click" />
         </div>

    </div>
 
</asp:Content>