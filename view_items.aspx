<%@ Page Title="Tiles and Ceramics" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="view_items.aspx.cs" Inherits="view_items" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link href="css2/prod.css" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<br /><br /><br /><br /><br />
    <div class="product-container">
        <asp:Repeater ID="ProductRepeater" runat="server">
            <ItemTemplate>
                <div class="product-card" data-name='<%# Eval("ProductName") %>'>
                <asp:HiddenField ID="HiddenProductID" runat="server" Value='<%# Eval("ProductID") %>' />
                    <asp:Image ID="ProductImage" class="product-image" runat="server" ImageUrl='<%# "~/UploadedTileImages/" + Eval("ImagePath") %>'  AlternateText="Image not available" />
                    <h3 class="product-name"><%# Eval("ProductName") %></h3>
                    <button class="add-to-cart">More Info</button><br />
                    <span class="product-price"><%# Eval("Price", "{0:C}") %></span>
                    
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <script>
    document.addEventListener("DOMContentLoaded", () => {
        const productCards = document.querySelectorAll(".product-card");

        productCards.forEach(card => {
            card.addEventListener("click", () => {
                const productId = card.getAttribute("data-id"); // Get Product ID
                const productName = card.getAttribute("data-name"); // Get Product Name
                
                // Redirect with Product ID and Name
                window.location.href = `product_details.aspx?id=${encodeURIComponent(productId)}&name=${encodeURIComponent(productName)}`;
           });
        });
    });
</script>

</asp:Content>
