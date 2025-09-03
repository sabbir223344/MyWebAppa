<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Site.aspx.cs" Inherits="MyWebApp.Site" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Nitol Niloy Group - Dashboard</title>
    <link rel="shortcut icon" href="logo-png.png" type="image/x-icon" />
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .form-container {
            background-color: #ffffff;
            padding: 40px 50px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            width: 350px;
        }
        .form-container h2 { text-align:center; margin-bottom:30px; color:#333; }
        label { display:block; margin-bottom:6px; font-weight:600; color:#333; }
        input, select {
            width:100%; padding:10px; margin-bottom:20px;
            border:1px solid #ccc; border-radius:6px; font-size:14px;
        }
        .btn { width:100%; padding:12px; background:#007BFF; color:white;
               border:none; border-radius:6px; font-size:16px; font-weight:bold; cursor:pointer; }
        .btn:hover { background:#0056b3; }
        .message { text-align:center; font-weight:bold; margin-top:10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <h2>Database Entry</h2>

            <label for="db-date">Database Date:</label>
            <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>

            <label for="db-type">Type of Database:</label>
            <asp:DropDownList ID="ddlType" runat="server">
                <asp:ListItem Value="" Disabled="true" Selected="true">Select a database type</asp:ListItem>
                <asp:ListItem Value="authentication">Authentication</asp:ListItem>
                <asp:ListItem Value="service">Service DB</asp:ListItem>
                <asp:ListItem Value="spd">SPD DB</asp:ListItem>
            </asp:DropDownList>

            <label for="db-upload">Database Upload:</label>
            <asp:DropDownList ID="ddlUpload" runat="server">
                <asp:ListItem Value="" Disabled="true" Selected="true">Select upload data</asp:ListItem>
                <asp:ListItem Value="172.16.8.221">172.16.8.221</asp:ListItem>
                <asp:ListItem Value="192.168.11.201">192.168.11.201</asp:ListItem>
                <asp:ListItem Value="One drive">One drive</asp:ListItem>
                <asp:ListItem Value="Network Free DC">Network Free DC</asp:ListItem>
                <asp:ListItem Value="External HDD">External HDD</asp:ListItem>
            </asp:DropDownList>

            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn" OnClick="btnSave_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
        </div>
    </form>
</body>
</html>
