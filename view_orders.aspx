<%@ Page Title="View Orders" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="view_orders.aspx.cs" Inherits="view_orders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style>
    body {
    background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
    font-family: 'Poppins', sans-serif;
    margin: 0;
    padding: 0;
}

/* Order Container */
.order-container {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    padding: 20px;
    margin-top:150px;
}

/* Order Card */
.order-card {
    background: white;
    width: 350px;
    margin: 20px;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
    position: relative;
    transition: transform 0.3s ease-in-out;
}

.order-card:hover {
    transform: scale(1.05);
}

/* Order Image */
.order-image {
    width: 100%;
    height: 200px;
    border-radius: 10px;
    object-fit: cover;
}

/* Order Details */
.order-details {
    padding: 10px;
}

.order-title {
    font-size: 18px;
    font-weight: bold;
    color: #333;
}

.order-info {
    font-weight: bold;
    font-size: 14px;
    color: #555;
}

/* Status Styling */
.status {
    font-weight: bold;
    color: black;
    padding: 5px 10px;
    border-radius: 5px;
}

.status.pending { background: orange; }
.status.completed { background: green; }
.status.cancelled { background: red; }

/* Floating Shape */
.shape {
    position: absolute;
    width: 50px;
    height: 50px;
    background: rgba(255, 99, 71, 0.2);
    border-radius: 50%;
    top: -10px;
    right: -10px;
    animation: float 3s infinite alternate;
}

@keyframes float {
    from { transform: translateY(0); }
    to { transform: translateY(-10px); }
}

/* Buttons */
.update-btn {
    background: #007bff;
    color: white;
    padding: 8px 12px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    margin-top: 10px;
}

.update-btn:hover {
    background: #0056b3;
}

/* Popup Styling */
.popup {
    display: none;
    position: fixed;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.3);
    text-align: center;
}

.popup input {
    width: 80%;
    padding: 8px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.popup button {
    background: #28a745;
    color: white;
    padding: 8px 12px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.popup button:hover {
    background: #218838;
}

.popup .close {
    background: red;
    margin-left: 10px;
}

/* Responsive Design */
@media (max-width: 768px) {
    .order-container {
        flex-direction: column;
        align-items: center;
        padding: 10px;
    }

    .order-card {
        width: 90%;
        margin: 15px;
    }

    .order-image {
        height: 150px;
    }

    .order-title {
        font-size: 16px;
    }

    .order-info {
        font-size: 12px;
    }

    .update-btn {
        padding: 6px 10px;
        font-size: 14px;
    }

    .popup {
        width: 90%;
        padding: 15px;
    }

    .popup input {
        width: 100%;
    }
}
</style>

<script>
    function showPopup(orderId) {
        document.getElementById("popup").style.display = "block";
        document.getElementById("<%= hiddenOrderId.ClientID %>").value = orderId;

        // Store popup open status in hidden field before postback
        document.getElementById("<%= hdnPopupStatus.ClientID %>").value = "open";
    }

    function closePopup() {
        document.getElementById("popup").style.display = "none";
        document.getElementById("<%= hdnPopupStatus.ClientID %>").value = "closed";
    }

    function validateAndSubmit() {
        var paymentId = document.getElementById("<%= txtPaymentId.ClientID %>").value;

        if (paymentId.trim() === "") {
            alert("Please enter a valid Payment ID.");
            return false; // Prevents form submission
        }

        // Store popup open status before postback
        document.getElementById("<%= hdnPopupStatus.ClientID %>").value = "open";

        return true; // Allows form submission
    }

    // Function to restore popup after postback
    window.onload = function () {
        var popupStatus = document.getElementById("<%= hdnPopupStatus.ClientID %>").value;
        if (popupStatus === "open") {
            document.getElementById("popup").style.display = "block";
        }
    };
</script>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<asp:ScriptManager ID="ScriptManager1" runat="server" />
    <div class="order-container">
        <asp:Repeater ID="OrdersRepeater" runat="server">
            <ItemTemplate>
                <div class="order-card">
                    <div class="shape"></div>
                    <img src='<%# "./UploadedTileImages/"+Eval("ProImagePath") %>' alt='Product Image' class="order-image" />
                    <div class="order-details">
                        <p class="order-title"><%# Eval("ProductName") %></p>
                        <p class="order-info">Price: ₹<%# Eval("Price") %> | Qty: <%# Eval("Quantity") %></p>
                        <p class="order-info">Total: ₹<%# Eval("Totalprice") %></p>
                        <p class="order-info">Date: <%# Eval("DateofPurchase") %></p>
                        <p class="order-info">Status: <%# Eval("Order_Status") %></p>
                        <p class="order-info">Payment Method: <%# Eval("Payment_Mode")%></p>

                      <%# Convert.ToString(Eval("Payment_Mode")) == "RazorPay Link" && Convert.ToInt32(Eval("ShowUpdateButton")) == 1 ? 
    "<button class='update-btn' onclick=\"showPopup('" + Eval("order_id") + "')\">Update Payment ID</button>" : "" %>

                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- Popup for updating Payment ID -->
   <asp:UpdatePanel ID="UpdatePanel1" runat="server">
    <ContentTemplate>
        <div id="popup" class="popup">
            <h3>Enter Payment ID</h3>
            <input type="hidden" id="hiddenOrderId" runat="server" />
            <asp:HiddenField ID="hdnPopupStatus" runat="server" />

            <asp:TextBox ID="txtPaymentId" runat="server" placeholder="Payment ID"></asp:TextBox>
            <br />
            <asp:Button ID="btnUpdatePayment" runat="server" Text="Update" CssClass="update-btn" 
                OnClick="btnUpdatePayment_Click"  />
            <button class="close" onclick="closePopup()">Close</button>
        </div>
    </ContentTemplate>
</asp:UpdatePanel>

</asp:Content>