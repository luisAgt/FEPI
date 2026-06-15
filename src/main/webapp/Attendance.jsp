<%-- 
    Document   : Attendance
    Created on : 20 may 2026, 5:13:50 p.m.
    Author     : XPxTBxLLX
--%>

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
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">

    <title>Registro de Asistencia</title>
</head>

<body class="login-body">

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="login-container">

        <form id="formAttendance" method="POST" action="SvAttendance" class="login-card">

            <h1 class="logo-title">ACCESCOM</h1>
            <h2 class="login-title">Registro de Asistencia</h2>

            <%
                String mensaje = (String) request.getAttribute("mensaje");
                String tipoMensaje = (String) request.getAttribute("tipoMensaje");

                if (mensaje != null) {
            %>

            <div class="alert <%= "success".equals(tipoMensaje)
                    ? "alert-success"
                    : "alert-danger" %>">
                <%= mensaje %>
            </div>

            <%
                }
            %>

            <input
                type="text"
                name="boleta"
                class="form-control"
                placeholder="Escanea tu boleta para verificar asistencias"
                autofocus
                autocomplete="off"
                onkeydown="if(event.key==='Enter'){ document.getElementById('formAttendance').submit(); }">

        </form>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>