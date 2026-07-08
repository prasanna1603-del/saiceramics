<%@ Page Title="" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="Remove_Background.aspx.cs" Inherits="Remove_Background" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<title>Image Background Remover</title>
     <style>
     @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap');

        * {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background-image: linear-gradient(120deg, #E8BCF1 0%, #D193DF 100%);
            background-attachment: fixed;
            background-repeat: no-repeat;
            background-size: cover;
        }

        .main {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin:100px auto;
        }

        .container {
            display: flex;
            max-width: 750px;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 20px;
            border-radius: 10px;
            box-shadow: rgba(0, 0, 0, 0.45) 0px 18px 16px;
            background-color: rgba(255, 255, 255, 0.7);
        }

        .container > h1 {
            text-shadow: 1px 1px rgb(200, 200, 200);
        }

        .container > p {
            font-size: 20px;
        }

        .container > .removing {
            font-size: 17px;
            letter-spacing: 2px;
        }

        .custum-file-upload {
            height: 170px;
            width: 280px;
            display: flex;
            flex-direction: column;
            align-items: space-between;
            gap: 20px;
            margin: 20px;
            cursor: pointer;
            align-items: center;
            justify-content: center;
            border: 2px dashed #cacaca;
            background-color: rgba(255, 255, 255, 1);
            padding: 1.5rem;
            border-radius: 10px;
            box-shadow: 0px 48px 35px -48px rgba(0,0,0,0.1);
        }

        .custum-file-upload .icon {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .custum-file-upload .icon svg {
            height: 80px;
            fill: rgba(75, 85, 99, 1);
        }

        .custum-file-upload .text {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .custum-file-upload .text span {
            font-weight: 400;
            color: rgba(75, 85, 99, 1);
        }

        .custum-file-upload input {
            display: none;
        }

        .buttons {
            display: flex;
            justify-content: space-between;
            width: 400px;
        }

        .buttons button {
            padding: 5px 10px;
            font-size: 18px;
            border: none;
            outline: none;
            background-color:rgb(204, 108, 231);
            border-radius: 5px;
            cursor: pointer;
            color: #ffff;
            box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px;
        }

        .buttons button:hover {
            background-color: #920DB7;
        }

        #resultImage {
            margin: 20px 0;
        }
        .instructions {
            margin-top: 20px;
            padding: 15px;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.8);
            box-shadow: rgba(0, 0, 0, 0.2) 0px 4px 10px;
            text-align: center;
            width: 90%;
            max-width: 600px;
        }

        .instructions h3 {
            font-size: 20px;
            color: #7D2AE8;
            margin-bottom: 10px;
        }

        .instructions ul {
            list-style: none;
            padding: 0;
        }

        .instructions li {
            font-size: 16px;
            color: #333;
            margin: 8px 0;
        }

     </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="main">

        <div class="container">
            <h1>Image Background Remover</h1>
            <p class="p">Upload your image here.</p>
            <label class="custum-file-upload" for="file" >
                <div class="icon">
                <svg xmlns="http://www.w3.org/2000/svg" fill="" viewBox="0 0 24 24"><g stroke-width="0" id="SVGRepo_bgCarrier"></g><g stroke-linejoin="round" stroke-linecap="round" id="SVGRepo_tracerCarrier"></g><g id="SVGRepo_iconCarrier"> <path fill="" d="M10 1C9.73478 1 9.48043 1.10536 9.29289 1.29289L3.29289 7.29289C3.10536 7.48043 3 7.73478 3 8V20C3 21.6569 4.34315 23 6 23H7C7.55228 23 8 22.5523 8 22C8 21.4477 7.55228 21 7 21H6C5.44772 21 5 20.5523 5 20V9H10C10.5523 9 11 8.55228 11 8V3H18C18.5523 3 19 3.44772 19 4V9C19 9.55228 19.4477 10 20 10C20.5523 10 21 9.55228 21 9V4C21 2.34315 19.6569 1 18 1H10ZM9 7H6.41421L9 4.41421V7ZM14 15.5C14 14.1193 15.1193 13 16.5 13C17.8807 13 19 14.1193 19 15.5V16V17H20C21.1046 17 22 17.8954 22 19C22 20.1046 21.1046 21 20 21H13C11.8954 21 11 20.1046 11 19C11 17.8954 11.8954 17 13 17H14V16V15.5ZM16.5 11C14.142 11 12.2076 12.8136 12.0156 15.122C10.2825 15.5606 9 17.1305 9 19C9 21.2091 10.7909 23 13 23H20C22.2091 23 24 21.2091 24 19C24 17.1305 22.7175 15.5606 20.9844 15.122C20.7924 12.8136 18.858 11 16.5 11Z" clip-rule="evenodd" fill-rule="evenodd"></path> </g></svg>
                </div>
                <div class="text">
                   <span>Click to upload image</span>
                </div>
                <input type="file" id="file">
            </label>
            


            <p class="removing" style="display: none;">Removing Background...</p>

            
            <div class="result" style="display: none;">
                <img id="resultImage" src="" alt="" width="400px">
                
                <div class="buttons">
                    <button onclick="location.reload()">Upload Again</button>
                    <button onclick="downloadFile()">Download Image</button>
                </div>
            </div>
            <!-- Instruction Section -->
                <div class="instructions">
                    <h3>How to Use:</h3>
                    <ul>
                        <li>📤 Upload your own design image.</li>
                        <li>🖼️ The background will be removed automatically.</li>
                        <li>⬇️ Download the design without background.</li>
                        <li>🔙 Go back to the customization page.</li>
                        <li>🎨 Insert your image, complete the design, and enjoy!</li>
                    </ul>
                </div>
        </div>
    </div>

    <!-- Script JS -->
    <script>
    let imageURL;
    
    document.getElementById('file').addEventListener('change', async function() {
    
        const fileInput = document.getElementById('file');
        const image = fileInput.files[0];

        document.querySelector('.custum-file-upload').style.display ='none';
        document.querySelector('.p').style.display ='none';
        document.querySelector('.removing').style.display ='';


        // Multipart file
        const formData = new FormData();
        formData.append('image_file', image);
        formData.append('size', 'auto');

        const apiKey = "MpTv5ufVx4LuG6eE7tCnMRKg";

        fetch('https://api.remove.bg/v1.0/removebg',{
            method:'POST',
            headers: {
                'X-Api-Key': apiKey
            },
            body: formData
        })
        .then(function(response){
            return response.blob()
        })
        .then(function(blob){
            const url = URL.createObjectURL(blob);
            imageURL = url;
            const resultImage = document.getElementById('resultImage');
            resultImage.src = url;
            document.querySelector('.removing').style.display ='none';
            document.querySelector('.result').style.display ='';
        })
        .catch(function(error){
            console.error('Error:', error);
            alert('Failed to remove background. Please try again.');
        });
    });

    function downloadFile(){
        if (!imageURL) {
            alert("No image to download!");
            return;
        }
        var a = document.createElement('a');
        a.href = imageURL;
        a.download = 'background_removed_image.png';
        document.body.appendChild(a);

        a.click();

        document.body.removeChild(a);
    }
    </script>
</asp:Content>

