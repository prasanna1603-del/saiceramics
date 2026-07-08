<%@ Page Title="" Language="C#" MasterPageFile="./Employee_MasterPage.master" AutoEventWireup="true" CodeFile="send_wrk_photos.aspx.cs" Inherits="send_wrk_photos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">


 <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600&family=Inter:wght@600&family=Lobster+Two:wght@700&display=swap" rel="stylesheet">
    
    <style>
        /* General Reset */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: radial-gradient(circle, #ffffff, #e6e6e6);
            color: #333;
            margin: 0;
            padding: 0;
        }

        /* Container Styling */
        .form-container {
            max-width: 600px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 15px;
            background: linear-gradient(145deg, #ffffff, #e0e0e0);
            box-shadow: 8px 8px 20px rgba(0, 0, 0, 0.1), -8px -8px 20px rgba(255, 255, 255, 0.5);
            position: relative;
            animation: popUp 3s ease-out;
            overflow: hidden;
        }

       /* Decorative Shapes with Rotation */
        .form-container::before,
        .form-container::after {
            content: '';
            position: absolute;
            width: 120px;
            height: 100px;
            background: radial-gradient(circle, #007bff, #0056b3);
            border-radius: 50%;
            opacity: 0.6;
            animation: rotateShape 10s infinite linear;
        }

        .form-container::before {
            top: -60px;
            left: -60px;
            animation: rotateShape 18s infinite linear;
        }

        .form-container::after {
            bottom: -60px;
            right: -60px;
            animation: rotateShape 8s infinite reverse linear;
        }


        /* Heading Styling */
        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 2.5rem;
            color: #333;
            text-transform: capitalize;
            position: relative;
            animation: fadeIn 1.2s ease-out;
        }

        .form-container h2::after {
            content: "";
            display: block;
            width: 100px;
            height: 4px;
            background: linear-gradient(145deg, #007bff, #0056b3);
            margin: 10px auto 0;
            border-radius: 2px;
            animation: growLine 1s ease-out;
        }

        /* Label Styling */
        .form-container label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #555;
            font-size: 1rem;
            letter-spacing: 0.5px;
        }

        /* Input Fields */
        .form-container input[type="text"],
        .form-container input[type="file"],
        .form-container input[type="datetime-local"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 1rem;
            background: #f8f8f8;
            box-shadow: inset 2px 2px 4px rgba(0, 0, 0, 0.1), inset -2px -2px 4px rgba(255, 255, 255, 0.5);
            transition: all 0.3s ease;
        }

        .form-container input[type="text"]:focus,
        .form-container input[type="file"]:focus,
        .form-container input[type="datetime-local"]:focus {
            outline: none;
            background: #ffffff;
            border: 1px solid #007bff;
            box-shadow: 0 0 8px rgba(0, 123, 255, 0.5);
        }

        /* Button Styling */
        .form-container button,
        .form-container input[type="submit"],
        .form-container input[type="button"] {
            width: 100%;
            padding: 12px;
            font-size: 1rem;
            font-weight: bold;
            color: white;
            background: linear-gradient(145deg, #007bff, #0056b3);
            border: none;
            border-radius: 8px;
            cursor: pointer;
            box-shadow: 2px 2px 8px rgba(0, 0, 0, 0.2), -2px -2px 8px rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        .form-container button:hover,
        .form-container input[type="submit"]:hover,
        .form-container input[type="button"]:hover {
            background: linear-gradient(145deg, #0056b3, #003d80);
            transform: translateY(-2px);
            box-shadow: 4px 4px 12px rgba(0, 0, 0, 0.3), -4px -4px 12px rgba(255, 255, 255, 0.2);
        }

        .form-container button:active {
            transform: translateY(0);
            box-shadow: 2px 2px 8px rgba(0, 0, 0, 0.2), -2px -2px 8px rgba(255, 255, 255, 0.2);
        }

        /* Animations */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes growLine {
            from {
                width: 0;
            }
            to {
                width: 100px;
            }
        }

        @keyframes rotateShape {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }

        @keyframes popUp {
            from {
                transform: scale(0.8);
                opacity: 0;
            }
            to {
                transform: scale(1);
                opacity: 1;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<br /><br /><br /><br /><br /><br />
    <div class="form-container">
        <h2>Upload Work Photos</h2>
        <asp:Panel ID="photoUploadPanel" runat="server">
        <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Visible="False"></asp:Label>

            <asp:Label ID="Label1" AssociatedControlID="areaName" runat="server" Text="Area Name"></asp:Label>
            <asp:TextBox ID="areaName" runat="server" placeholder="Enter area name"></asp:TextBox>

            <asp:Label ID="Label3" AssociatedControlID="latitude" runat="server" Text="Latitude"></asp:Label>
            <asp:TextBox ID="latitude" runat="server" 
                placeholder="Get current location latitude by clicking 'Get Location'" 
                ></asp:TextBox>

            

            <asp:Label ID="Label4" AssociatedControlID="longitude" runat="server" Text="Longitude"></asp:Label>
            <asp:TextBox ID="longitude" runat="server" 
                placeholder="Get current location longitude by clicking 'Get Location'" 
                ></asp:TextBox>

            <asp:Label ID="Label5" AssociatedControlID="photoUpload" runat="server" Text="Upload Photo"></asp:Label>
            <asp:FileUpload ID="photoUpload" runat="server" />
            <asp:Button ID="getLocationBtn" runat="server" Text="Get Current Location" OnClientClick="getLocation(); return false;" />
            <br /><br />
            <asp:Button ID="submitButton" runat="server" Text="Submit" OnClick="SubmitButton_Click" />
        </asp:Panel>
    </div>

    <script>
        $(document).ready(function () {
            $('#getLocationBtn').click(function () {
                getLocation();
            });
        });
        $(document).ready(function () {
            $('#getLocationBtn').click(function (e) {
                e.preventDefault(); // prevent default form submission
                getLocation();
            });
        });
        function getLocation() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function (position) {
                    document.getElementById('<%= latitude.ClientID %>').value = position.coords.latitude;
                    document.getElementById('<%= longitude.ClientID %>').value = position.coords.longitude;
                });
            } else {
                alert('Geolocation is not supported by this browser.');
            }
        }

        window.onload = function () {
            getLocation();
        };
        function showPosition(position) {
            var latitude = position.coords.latitude;
            var longitude = position.coords.longitude;
            $('#latitudeTextBox').val(latitude);
            $('#longitudeTextBox').val(longitude);
        }
    </script>
</asp:Content>