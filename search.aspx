<%@ Page Title="Search Products" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="search.aspx.cs" Inherits="search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
                body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #f8f9fa, #e9ecef);
        }

        h2 {
            text-align: center;
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .search-container {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-bottom: 20px;
        }

        .search-box {
            position: relative;
            display: flex;
            align-items: center;
            background: white;
            border-radius: 25px;
            padding: 5px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }

        .search-box input {
            width: 300px;
            padding: 10px 40px 10px 15px;
            border: none;
            border-radius: 25px;
            outline: none;
            transition: 0.3s;
            font-size: 16px;
        }
        
        .search-box input:focus {
            box-shadow: 0 0 8px rgba(0, 123, 255, 0.5);
        }

        .search-box .mic-icon {
            position: absolute;
            right: 10px;
            background: white;
            border: none;
            color: white;
            padding: 10px;
            border-radius: 50%;
            cursor: pointer;
            transition: 0.3s;
            font-size: 18px;
        }

        .search-box .mic-icon:hover {
            background: white;
        }

        label {
            font-weight: bold;
            margin-bottom: 5px;
            display: block;
            color: #333;
        }

        .form-control {
            width: 300px;
            padding: 10px;
            border-radius: 8px;
            border: 2px solid #ddd;
            transition: 0.3s;
            font-size: 16px;
        }

        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
        }

        .product-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
        }

        .product-card {
            width: 280px;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            background: white;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s;
            text-align: center;
        }
        
        .product-card:hover {
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.2);
        }
        
        .product-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            transition: 0.3s;
        }

        .product-card:hover img {
            transform: scale(1.1);
        }
        
        .product-info {
            padding: 15px;
        }
        
        .product-info h5 {
            font-size: 18px;
            margin-bottom: 5px;
            font-weight: bold;
        }
        
        .product-info .price {
            font-weight: bold;
            font-size: 16px;
            color: #28a745;
        }

        /* 3D Button Effect */
                /* 3D Button Effect */
               /* 3D Button with Drop Effect & Letter Animation */
        .button-3d {
            background: linear-gradient(145deg, #ff7b00, #cc5500);
            color: white;
            font-size: 16px;
            font-weight: bold;
            padding: 14px 30px;
            border-radius: 50px 10px 50px 10px;
            border: none;
            cursor: pointer;
            margin-top:5px;
            transition: all 0.3s ease-in-out;
            box-shadow: 6px 6px 12px rgba(0, 0, 0, 0.4), 
                        -4px -4px 10px rgba(255, 255, 255, 0.1);
            position: relative;
            display: inline-block;
            text-transform: uppercase;
            overflow: hidden;
        }

        /* Drop Effect on Hover */
        .button-3d:hover {
            transform: translateY(-8px);
            box-shadow: 10px 10px 20px rgba(0, 0, 0, 0.5), 
                        -6px -6px 12px rgba(255, 255, 255, 0.2);
            border-radius: 10px 50px 10px 50px;
        }

        /* Click Effect - Button presses down */
        .button-3d:active {
            transform: translateY(2px);
            box-shadow: 3px 3px 6px rgba(0, 0, 0, 0.3), 
                        -2px -2px 6px rgba(255, 255, 255, 0.1);
        }

        /* Letter Rearrangement Animation */
        .button-3d span {
            display: inline-block;
            transition: transform 0.3s ease-in-out;
        }

        .button-3d:hover span:nth-child(1) { transform: translateY(-5px) rotate(-10deg); }
        .button-3d:hover span:nth-child(2) { transform: translateY(3px) rotate(15deg); }
        .button-3d:hover span:nth-child(3) { transform: translateY(-4px) rotate(-7deg); }
        .button-3d:hover span:nth-child(4) { transform: translateY(2px) rotate(8deg); }
        .button-3d:hover span:nth-child(5) { transform: translateY(-3px) rotate(-5deg); }



    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <br /><br /><br /><br /><br />
    <h2>Search Product</h2>

    <div class="search-container">
        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" placeholder="Search for products..." CssClass="form-control"></asp:TextBox>
            <button type="button" class="mic-icon" onclick="startVoiceSearch()">🎙️</button>

        </div>
         <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="button-3d" OnClick="btnSearch_Click" />

    </div>

    <div>
        <label>Select Tile Type:</label>
        <asp:DropDownList ID="ddlTileType" runat="server" CssClass="form-control"></asp:DropDownList>
            </div>

   

   

    <div class="product-container">
        <asp:Repeater ID="rptProducts" runat="server">
            <ItemTemplate>
                <div class="product-card">
                    <asp:Image ID="ProductImage" CssClass="product-image" runat="server" 
                        ImageUrl='<%# GetImageUrl(Eval("ImagePath")) %>' 
                        AlternateText="Image not available" />
                    <div class="product-info">
                        <h5><%# Eval("ProductName") %></h5>
                        <span class="price">₹<%# Eval("Price") %></span>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <script>
       

        function startVoiceSearch() {
    let recognition = new (window.SpeechRecognition || window.webkitSpeechRecognition)();
    recognition.interimResults = false;
    recognition.maxAlternatives = 1;
    recognition.lang = 'en-US';

    recognition.onresult = function (event) {
        let result = event.results[0][0].transcript;
        
        // Trim unwanted punctuation like dots, commas, etc.
        result = result.replace(/[.,!?]$/, "").trim();

        document.getElementById('<%= txtSearch.ClientID %>').value = result;
        document.getElementById('<%= btnSearch.ClientID %>').click();
    };

    recognition.onerror = function (event) {
        alert("Voice recognition error: " + event.error);
    };

    recognition.start();
}

    </script>
</asp:Content>
