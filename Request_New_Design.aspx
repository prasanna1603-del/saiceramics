<%@ Page Title="" Language="C#" MasterPageFile="./UserMasterPage.master" AutoEventWireup="true" CodeFile="Request_New_Design.aspx.cs" Inherits="Request_New_Design" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tile Customization</title>

    <!-- Load Fabric.js -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/fabric.js/5.2.4/fabric.min.js"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

    <style>
        /* Import Google Font */
@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap');

/* Body Styling */
body {
    font-family: 'Montserrat', sans-serif;
    background:white;
    color: white;
    text-align: center;
    margin: 150px;
    padding: 20px;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Container */
.container {
    background: #ECCCF6;
    backdrop-filter: blur(10px);
    padding: 30px;
    margin:800px auto;
    margin-top:1650px;
    border-radius: 15px;
    box-shadow: 0px 18px 29px rgba(0, 0, 0, 0.8);
    max-width: 700px;
    transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
    animation: fadeIn 1s ease-in-out;
    border: 2px solid rgba(255, 255, 255, 0.2);
}

/* Container Hover Effect */
.container:hover {
    transform: scale(1.02);
    box-shadow: 0px 15px 30px rgba(255, 255, 255, 0.2);
}
/* Floating Decorative Shape */
.floating-shape {
    position: fixed;  /* Fixed to stay within view */
    width: 100px;
    height: 100px;
    display: flex;
    flex-wrap: wrap;
    gap: 5px;
    animation: floatAround 10s infinite alternate ease-in-out;
    opacity: 0.7;
    z-index: -1; /* Pushing behind content */
}


/* Individual Squares */
.floating-shape div {
    width: 45px;
    height: 45px;
    background: linear-gradient(135deg, #9D10C4, #D58AEA);
    box-shadow: 2px 2px 10px rgba(0, 0, 0, 0.3);
    transition: transform 0.3s ease-in-out;
}

/* Keyframe Animation for Floating Effect */
@keyframes floatAround {
    0% { transform: translate(0, 0) rotate(0deg); }
    25% { transform: translate(50px, 30px) rotate(10deg); }
    50% { transform: translate(-50px, -30px) rotate(-10deg); }
    75% { transform: translate(50px, 30px) rotate(10deg); }
    100% { transform: translate(0, 0) rotate(0deg); }
}


/* Toolbar */
.toolbar {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-bottom: 15px;
    gap: 5px;
}

/* Buttons */
.icon-button {
    background: rgba(255, 255, 255, 0.2);
    border: none;
    cursor: pointer;
    font-size: 24px;
    transition: transform 0.3s ease, background 0.3s ease;
    padding: 12px;
    border-radius: 8px;
    color: #980CC6;
    box-shadow: 0px 4px 8px rgba(255, 255, 255, 0.2);
}

.icon-button:hover {
    transform: scale(1.2);
    background: rgba(255, 255, 255, 0.3);
}

/* Unique Button Colors */
#deleteImage {
    color: red;
}

#deleteImage:hover {
    background: rgba(255, 0, 0, 0.3);
}

#undo {
    color: cyan;
}

#undo:hover {
    background: rgba(0, 255, 255, 0.3);
}

#redo {
    color: lime;
}

#redo:hover {
    background: rgba(0, 255, 0, 0.3);
}

/* File Input & Select */
select, input {
    margin: 12px 0;
    padding: 12px;
    border-radius: 8px;
    border: black;
    width: 90%;
    max-width: 500px;
    font-size: 16px;
    background:rgb(239, 228, 241);
    color: #880CAB;
    transition: all 0.3s ease-in-out;
    box-shadow: 0px 4px 8px rgba(255, 255, 255, 0.2);
}

#textSize{
margin: 12px 0;
    padding: 12px;
    border-radius: 8px;
    border: black;
    width: 50%;
    max-width: 100px;
    font-size: 16px;
    background:rgb(239, 228, 241);
    color: #880CAB;
    transition: all 0.3s ease-in-out;
    box-shadow: 0px 4px 8px rgba(255, 255, 255, 0.2);
}
.rqbutton {
    margin: 12px 0;
    padding: 12px;
    border-radius: 8px;
    border: black;
    width: 90%;
    max-width: 500px;
    font-size: 16px;
    background:rgb(239, 228, 241);
    color: #880CAB;
    transition: all 0.3s ease-in-out;
    box-shadow: 0px 4px 8px rgba(255, 255, 255, 0.2);
}
/* Input & Button Hover Effects */
select:hover, input:hover {
    background: rgb(164, 18, 204);
    transform: scale(1.05);
    color:White;
}
.rqbutton:hover {
    background: rgb(164, 18, 204);
    transform: scale(1.05);
    color:White;
}

/* Canvas & Image Container */
.canvas-container {
    position: relative;
    display: inline-block;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0px 4px 8px rgba(255, 255, 255, 0.2);
}

/* Tile Image */
#tileImage {
    position: absolute;
    top: 0;
    left: 0;
    width: 500px;
    height: 500px;
    z-index: 0;
    opacity: 0.9;
}

/* Canvas */
canvas {
    position: absolute;
    top: 0;
    left: 0;
    border: 3px solid white;
    width: 500px;
    height: 500px;
    z-index: 1;
    transition: transform 0.3s ease-in-out;
}

/* Merge Tile Section */
#mergedTileContainer {
    margin-top: 25px;
    padding: 12px;
    border: 2px dashed rgba(255, 255, 255, 0.5);
    display: none;
    animation: fadeIn 1s ease-in-out;
    border-radius: 10px;
}

#mergedTileImage {
    max-width: 100%;
    border-radius: 12px;
    box-shadow: 0px 5px 15px rgba(255, 255, 255, 0.2);
    transition: transform 0.3s ease-in-out;
}

/* Hover Effect for Merged Image */
#mergedTileImage:hover {
    transform: scale(1.05);
}

/* Fade-In Animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-15px); }
    to { opacity: 1; transform: translateY(0); }
}

    
/* Background Removal Section */
.bg-removal-container {
    margin-top: 20px;
    padding: 15px;
    background: linear-gradient(135deg, rgb(226, 179, 240), #D473EF);
    border-radius: 10px;
    color: white;
    font-weight: bold;
    box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.3);
    transform: scale(1);
    transition: transform 0.3s ease-in-out;
}

.bg-removal-container:hover {
    transform: scale(1.05);
}

.bg-removal-container a {
    color: white;
    text-decoration: none;
    font-size: 18px;
}

.bg-removal-container a:hover {
    text-decoration: underline;
}

/* Button for Background Removal Link */
.remove-bg-button {
    display: inline-block;
    background: #F0C2FC;
    color: white;
    padding: 12px 20px;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    text-decoration: none;
    transition: transform 0.3s, background 0.3s;
}

.remove-bg-button:hover {
    background: #7B0E99;
    transform: scale(1.1);
}
/* Import Google Fonts */
@import url('https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Playfair+Display:wght@500&display=swap');

/* Tile Customization Title */
h1 {
    font-family: 'Bebas Neue', sans-serif;
    font-size: 50px;
    text-transform: uppercase;
    color: #ffffff;
    background: linear-gradient(45deg, #9D10C4, #D58AEA);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    text-shadow: 4px 4px 10px #860DA8;
    letter-spacing: 2px;
    transition: all 0.4s ease-in-out;
    position: relative;
    display: inline-block;
}

/* H1 Hover Effect - Glitchy Shake */
h1:hover {
    transform: scale(1.1);
    text-shadow: 5px 5px 20px rgb(184, 25, 229), 
                 -5px -5px 20px rgb(138, 16, 173);
    animation: glitch 0.3s infinite alternate;
}

/* Glitch Animation */
@keyframes glitch {
    0% { transform: skew(-5deg); }
    50% { transform: skew(5deg); }
    100% { transform: skew(-5deg); }
}



        .file-upload-container {
            position: relative;
            display: inline-block;
            width: 450px;
            margin:5px;
        }

        .file-label {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #CF7CE6, #D54DFC);
            color: white;
            font-size: 16px;
            font-weight: bold;
            border-radius: 25px;
            cursor: pointer;
            transition: 0.3s ease;
            box-shadow: 0 4px 15px #791794;
        }

        .file-label:hover {
            background: linear-gradient(135deg, #CF7CE6, #D54DFC);
            transform: scale(1.05);
            box-shadow: 0 6px 20px #791794;
        }

        .file-label span {
            font-size: 18px;
        }

        .file-input {
            display: none;
        }
/* Label Styling */
label {
    font-family: 'Playfair Display', serif;
    font-size: 20px;
    color: rgb(134, 21, 165);
    text-transform: uppercase;
    letter-spacing: 1px;
    text-shadow: 2px 2px 8px #860DA8;
    padding: 8px 10px;
    border-radius: 1px;
    display: inline-block;
    transition: transform 0.3s ease-in-out;
}
.label-msg {
    font-family: 'Playfair Display', serif;
    font-size: 20px;
    color: rgb(134, 21, 165);
    text-transform: uppercase;
    letter-spacing: 1px;
    text-shadow: 2px 2px 8px #860DA8;
    padding: 8px 10px;
    border-radius: 1px;
    display: inline-block;
    transition: transform 0.3s ease-in-out;
}
/* CSS */
.popup-visible {
    display: block !important;
}
#colorPicker {
    margin-left: 10px;
    border: none;
    width: 40px;
    height: 40px;
    cursor: pointer;
}

 #stickerPalette {
    display: none;
    position: fixed;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    background: white;
    padding: 15px;
    border-radius: 10px;
    box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.3);
    z-index: 1000;
}

/* Optional: Add Close Button */
#stickerPalette::after {
    content: "✖";
    position: absolute;
    top: 5px;
    right: 10px;
    cursor: pointer;
    font-size: 18px;
}

#stickerPalette::after:hover {
    color: red;
}

        #stickerPalette img {
            width: 50px;
            margin: 5px;
            cursor: grab;
        }
         .controls 
         { 
             display: flex; justify-content: center; align-items: center; gap: 10px; margin-top: 10px; 
           }
        #brushSize, #drawColor { display: none; }/* Responsive Design for Mobile */

/* Responsive Design */
@media (max-width: 768px) {
    .container {
        width: 95%;
        padding: 15px;
    }

    .tools {
        flex-direction: column;
        align-items: center;
    }

    #canvas {
        height: 300px;
    }

    .floating-shape {
        width: 70px;
        height: 70px;
    }
}

    </style>
    <script src="js/owl.carousel.min.js"></script>
    

    <script>
   document.addEventListener("DOMContentLoaded", function () {
    const numShapes = 10; 
    const body = document.body;
    const screenWidth = window.innerWidth;
    const screenHeight = window.innerHeight;

    for (let i = 0; i < numShapes; i++) {
        let shape = document.createElement("div");
        shape.classList.add("floating-shape");

        // Create small squares inside
        for (let j = 0; j < 4; j++) {
            let smallSquare = document.createElement("div");
            shape.appendChild(smallSquare);
        }

        // Ensure even distribution across the four quadrants
        let x = (i % 2 === 0) ? Math.random() * (screenWidth / 2) : Math.random() * (screenWidth / 2) + (screenWidth / 2);
        let y = (i % 4 < 2) ? Math.random() * (screenHeight / 2) : Math.random() * (screenHeight / 2) + (screenHeight / 2);

        shape.style.top = y + "px"; 
        shape.style.left = x + "px"; 
        shape.style.animationDelay = Math.random() * 5 + "s"; 

        body.appendChild(shape);
    }
});


</script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

        <div class="container">
            <h1>Tile Customization</h1>
            <br />
            <asp:Label ID="lblMessage" CssClass="label-msg" runat="server" Text=""></asp:Label>
            <label>Select a Tile:</label>
<asp:DropDownList ID="ddlTileSelector" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlTileSelector_SelectedIndexChanged" CssClass="image-dropdown"></asp:DropDownList>



            
            
            <div class="file-upload-container">
        <label for="designImage" class="file-label">
            <span>📁 Upload Your Design</span>
        </label>
        <input type="file" id="designImage" class="file-input" accept="image/*">
    </div>
   

    

            <div class="toolbar">
                <button type="button" id="deleteImage" class="icon-button"><i class="fas fa-trash"></i></button>
                <button type="button" id="undo" class="icon-button"><i class="fas fa-undo"></i></button>
                <button type="button" id="redo" class="icon-button"><i class="fas fa-redo"></i></button>
                <button type="button" id="drawTool" class="icon-button"><i class="fas fa-pencil-alt"></i></button>
               
                <input type="range" id="brushSize" min="1" max="20" value="5">
                <input type="color" id="drawColor" value="#000000">
      
                <button id="eraserTool" class="icon-button"><i class="fas fa-eraser"></i></button>
                <button type="button" id="stickerTool" class="icon-button"><i class="fas fa-icons"></i></button>
                <button type="button" id="textTool" class="icon-button"><i class="fas fa-font"></i></button>
                <input type="color" id="colorPicker" value="#000000" style="display: none;">
                <input type="range" id="textSize" min="10" max="100" value="30" style="display: none;">


            </div>

             <div id="stickerPalette">
                <img src="sticker-images/des1.png" class="sticker" />
                <img src="sticker-images/des2.png" class="sticker" />
                <img src="sticker-images/des3.png" class="sticker" />
                <img src="sticker-images/des4.png" class="sticker" />
                <img src="sticker-images/des5.png" class="sticker" />
                <img src="sticker-images/des6.png" class="sticker" />
                <img src="sticker-images/des7.png" class="sticker" />
                <img src="sticker-images/des8.png" class="sticker" />
                <img src="sticker-images/des9.png" class="sticker" />
                <img src="sticker-images/des10.png" class="sticker" />
                <img src="sticker-images/des11.png" class="sticker" />
                <img src="sticker-images/des12.png" class="sticker" />
                <img src="sticker-images/des13.png" class="sticker" />
                <img src="sticker-images/des14.png" class="sticker" />
                <img src="sticker-images/des15.png" class="sticker" />
                
            </div>

            <div class="canvas-container">
                <img id="tileImage" src="" alt="Tile Background" />
                <canvas id="tileCanvas"></canvas>
            </div>
            <br />

            <button type="button" class="rqbutton" id="mergeDesign">Merge Design</button>
            <button type="button" class="rqbutton" id="downloadTile">Download Final Tile</button>
            
            <div id="mergedTileContainer">
                <h3>Merged Tile Preview:</h3>
                <img id="mergedTileImage" src="" alt="Merged Tile">
            </div>
            <asp:HiddenField ID="hfMergedImage" runat="server" />


            <asp:HiddenField ID="hfTileImageUrl" runat="server" />
        <asp:Button ID="Button1" runat="server" Text="Request Design" OnClick="btnRequestDesign_Click"/>
       

            <div class="bg-removal-container">
                <p>Having your own design and want only that design without its background? <a href="Remove_Background.aspx" target="_blank" class="remove-bg-button">Click Here</a></p>
            </div>
        </div>
 
 <script>
    document.addEventListener("DOMContentLoaded", function () {
        const canvas = new fabric.Canvas('tileCanvas', { width: 500, height: 500 });
         const designImageInput = document.getElementById('designImage');
        const mergeButton = document.getElementById('mergeDesign');
        const downloadButton = document.getElementById('downloadTile');
        const deleteButton = document.getElementById('deleteImage');
        const undoButton = document.getElementById('undo');
        const redoButton = document.getElementById('redo');
        const tileImageElement = document.getElementById('tileImage');
        const mergedTileContainer = document.getElementById('mergedTileContainer');
        const mergedTileImage = document.getElementById('mergedTileImage');
        const tileImageUrl = document.getElementById('<%= hfTileImageUrl.ClientID %>').value;
        const drawTool = document.getElementById("drawTool");
        const drawColor = document.getElementById("drawColor");
        const brushSize = document.getElementById("brushSize"); 
        const eraserTool = document.getElementById("eraserTool");
        
        let undoStack = [];
        let redoStack = [];
        let isDrawing = false;

        /* Add brush size slider
        brushSize.type = "range";
        brushSize.min = 1;
        brushSize.max = 20;
        brushSize.value = 5;
        brushSize.style.display = "none";
        document.body.appendChild(brushSize);*/

        document.querySelectorAll("button").forEach((btn) => {
            btn.addEventListener("click", function (event) {
                event.preventDefault(); // Stop form submission
            });
        });
        // Enable drawing
        drawTool.addEventListener("click", function () {
            isDrawing = !isDrawing;
             isErasing = false;
            canvas.isDrawingMode = isDrawing;
            drawColor.style.display = isDrawing ? "block" : "none";
            brushSize.style.display = isDrawing ? "block" : "none";

            if (isDrawing) {
                canvas.freeDrawingBrush.color = drawColor.value;
                canvas.freeDrawingBrush.width = parseInt(brushSize.value, 10);
            }
        });

        drawColor.addEventListener("input", function () {
            if (isDrawing) {
                canvas.freeDrawingBrush.color = drawColor.value;
            }
        });

        brushSize.addEventListener("input", function () {
            if (isDrawing) {
                canvas.freeDrawingBrush.width = parseInt(brushSize.value, 10);
            }
        });

        eraserTool.addEventListener("click", function () {
           
            const objects = canvas.getObjects();
            if (objects.length > 0) {
                canvas.remove(objects[objects.length - 1]); // Remove the last object
                canvas.renderAll();
            }
        });

      const textTool = document.getElementById("textTool");
const colorPicker = document.getElementById("colorPicker");
const textSize = document.getElementById("textSize");

let isTextActive = false;

textTool.addEventListener("click", function () {
    isTextActive = !isTextActive;
    
    colorPicker.style.display = isTextActive ? "block" : "none";
    textSize.style.display = isTextActive ? "block" : "none";

    if (isTextActive) {
        let text = new fabric.Textbox("Your Text", {
            left: 100,
            top: 100,
            fontSize: parseInt(textSize.value, 10),
            fill: colorPicker.value,
            fontFamily: "Arial",
            editable: true
        });

        canvas.add(text);
        canvas.setActiveObject(text);
        saveState();
    }
});

// Change color of selected text
colorPicker.addEventListener("input", function () {
    let activeObject = canvas.getActiveObject();
    if (activeObject && activeObject.type === "textbox") {
        activeObject.set("fill", this.value);
        canvas.renderAll();
        saveState();
    }
});

// Change size of selected text
textSize.addEventListener("input", function () {
    let activeObject = canvas.getActiveObject();
    if (activeObject && activeObject.type === "textbox") {
        activeObject.set("fontSize", parseInt(this.value, 10));
        canvas.renderAll();
        saveState();
    }
});

                   
       const stickerPalette = document.getElementById("stickerPalette");
const stickerTool = document.getElementById("stickerTool");

// Toggle Sticker Palette Visibility as a Popup
stickerTool.addEventListener("click", function (event) {
    event.stopPropagation(); // Prevent immediate closing
    stickerPalette.style.display = (stickerPalette.style.display === "block") ? "none" : "block";
});

// Close Sticker Palette When Clicking Outside
document.addEventListener("click", function (event) {
    if (stickerPalette.style.display === "block" && !stickerPalette.contains(event.target) && event.target !== stickerTool) {
        stickerPalette.style.display = "none";
    }
});

// Add Stickers to Canvas
document.querySelectorAll(".sticker").forEach(img => {
    img.addEventListener("click", function () {
        fabric.Image.fromURL(img.src, function (sticker) {
            sticker.set({ left: 100, top: 100, scaleX: 0.5, scaleY: 0.5 });
            canvas.add(sticker);
            saveState();
        });
    });
});


        function saveState() {
            redoStack = [];
            undoStack.push(JSON.stringify(canvas.toJSON()));
        }

        

        designImageInput.addEventListener("change", function (event) {
            const reader = new FileReader();
            reader.onload = function (e) {
                fabric.Image.fromURL(e.target.result, function (img) {
                    img.set({ left: 100, top: 100, scaleX: 0.5, scaleY: 0.5 });
                    canvas.add(img);
                    saveState();
                });
            };
            reader.readAsDataURL(event.target.files[0]);
        });

        mergeButton.addEventListener("click", function () {
            const mergedCanvas = document.createElement("canvas");
            mergedCanvas.width = 500;
            mergedCanvas.height = 500;
            const ctx = mergedCanvas.getContext("2d");

            ctx.drawImage(tileImageElement, 0, 0, 500, 500);

            const fabricDataUrl = canvas.toDataURL("image/png");
            const overlayImage = new Image();
            overlayImage.src = fabricDataUrl;
            overlayImage.onload = function () {
                ctx.drawImage(overlayImage, 0, 0, 500, 500);
                mergedTileContainer.style.display = "block";
                mergedTileImage.src = mergedCanvas.toDataURL("image/png");
                
        // Store the Base64 data in the hidden field
        document.getElementById('<%= hfMergedImage.ClientID %>').value = mergedCanvas.toDataURL("image/png");
         };
        });

        downloadButton.addEventListener("click", function () {
            const link = document.createElement("a");
            link.href = mergedTileImage.src;
            link.download = "custom_tile.png";
            link.click();
        });

        deleteButton.addEventListener("click", function () {
            const activeObject = canvas.getActiveObject();
            if (activeObject) {
                canvas.remove(activeObject);
                saveState();
            }
        });

        undoButton.addEventListener("click", function () {
            if (undoStack.length > 1) {
                redoStack.push(undoStack.pop());
                canvas.loadFromJSON(undoStack[undoStack.length - 1], () => {
                    canvas.renderAll();
                });
            }
        });

        redoButton.addEventListener("click", function () {
            if (redoStack.length > 0) {
                undoStack.push(redoStack.pop());
                canvas.loadFromJSON(undoStack[undoStack.length - 1], () => {
                    canvas.renderAll();
                });
            }
        });

        if (tileImageUrl) loadTileImage(tileImageUrl);
    });
</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const tileSelector = document.getElementById('<%= ddlTileSelector.ClientID %>');
        const tileImageElement = document.getElementById("tileImage");

        function loadTileImage(tilePath) {
            if (!tilePath || tilePath.trim() === "") return;
            tileImageElement.src = tilePath;
        }

        tileSelector.addEventListener("change", function () {
            loadTileImage(this.value);
        });

        if (tileSelector.value) {
            loadTileImage(tileSelector.value);
        }

        // Convert dropdown options into images
        document.querySelectorAll("#<%= ddlTileSelector.ClientID %> option").forEach(option => {
            const imageUrl = option.value;
            option.style.backgroundImage = `url('${imageUrl}')`;
            option.style.paddingLeft = "40px"; // Ensure text doesn't overlap image
            option.style.height = "40px"; 
        });
    });
</script>

</asp:Content>