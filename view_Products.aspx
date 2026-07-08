<%@ Page Title="" Language="C#" MasterPageFile="./Employee_MasterPage.master" AutoEventWireup="true" CodeFile="view_Products.aspx.cs" Inherits="view_Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link href="css2/prod.css" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<br /><br /><br /><br /><br />
    <div class="product-container">
        <asp:Repeater ID="ProductRepeater" runat="server">
            <ItemTemplate>
                <div class="product-card" data-name='<%# Eval("ProductName") %>'>
                    <asp:Image ID="ProductImage" class="product-image" runat="server" ImageUrl='<%# GetImageUrl(Eval("ImagePath")) %>' AlternateText="Image not available" />
                    <br /><br /><br />
                    <h3 class="product-name"><%# Eval("ProductName") %></h3>
                    <span class="product-price"><%# Eval("Price", "{0:C}") %></span>
                    
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <script>
    document.addEventListener("DOMContentLoaded", () => {
        const productImages = document.querySelectorAll(".product-image");
        
        productImages.forEach(image => {
            image.addEventListener("click", () => {
                const productName = image.parentElement.querySelector(".product-name");
                if (productName.style.display === "block") {
                    productName.style.display = "none";
                } else {
                    productName.style.display = "block";
                }
            });
        });
    });
</script>

</asp:Content>
