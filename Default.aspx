<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AppSiuu._Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>AppSiuu</title>

    <!-- Manifest para PWA -->
    <link rel="manifest" href="manifest.json">
    <meta name="theme-color" content="#0078d7">

    <!-- Registrar el Service Worker -->
    <script>
        if ("serviceWorker" in navigator) {
            navigator.serviceWorker.register("service-worker.js")
                .then(() => console.log("✅ Service Worker registrado"))
                .catch(err => console.error("❌ Error al registrar SW:", err));
        }
    </script>

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #ff9a9e, #fad0c4); /* Fondo degradado */
            font-family: Arial, sans-serif;
        }

        .container {
            text-align: center;
        }

        .btn-face {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 20px 40px;
            font-size: 40px;
            border-radius: 50%;
            cursor: pointer;
            transition: 0.3s;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .btn-face:hover {
            background-color: #45a049;
            transform: scale(1.1);
        }

        .images {
            margin-top: 20px;
        }

        .images img {
            margin: 10px;
            border-radius: 15px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- Botón con carita -->
            <asp:Button ID="btnFace" runat="server" 
                        Text="😊" 
                        CssClass="btn-face" 
                        OnClick="btnFace_Click" />

            <!-- Imágenes de gatitos -->
            <div class="images">
                <img src="icons/Gatito1.png" alt="Gatito 1" width="150" height="150" />
                <img src="icons/Gatito2.png" alt="Gatito 2" width="150" height="150" />
            </div>
        </div>
    </form>
</body>
</html>
