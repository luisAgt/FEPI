<%@page import="com.equipo1.entities.Users"%>
<%
    Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (user == null || role == null || !role.equals("ADMIN")) {
        response.sendRedirect("Login.jsp");
        return;
    }

    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <title>Registro de Usuarios</title>
</head>

<body class="login-body">

<div class="escom-header">
    <h1>ACCESCOM</h1>
    <p>Escuela Superior de Cómputo - IPN</p>
</div>

<div class="login-container">

    <form action="SvRegister" method="POST" class="login-card">

        <h1 class="logo-title">ACCESCOM</h1>
        <h2 class="login-title">Registro de Usuarios</h2>

        <% String mensaje = (String) request.getAttribute("mensaje");
           String tipoMensaje = (String) request.getAttribute("tipoMensaje");

           if (mensaje != null) { %>

            <div class="alert alert-<%= "success".equals(tipoMensaje) ? "success" : "danger" %>">
                <%= mensaje %>
            </div>

        <% } %>

        <input
            type="text"
            name="qr"
            id="qrInput"
            class="form-control"
            placeholder="Escanea tu credencial"
            autofocus
            autocomplete="off">

    </form>

</div>

<script>
    const qrInput = document.getElementById('qrInput');

    qrInput.addEventListener("keypress", function(event){
        if(event.key === "Enter"){
            event.preventDefault();
            this.form.submit();
        }
    });

    window.onload = function() {
        qrInput.focus();
    }
</script>

<div class="escom-footer">
    <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
</div>

</body>
</html>