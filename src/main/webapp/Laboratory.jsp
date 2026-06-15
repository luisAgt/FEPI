<%-- 
    Document   : Laboratory
    Created on : 25 may 2026, 1:04:44 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%
    Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (user == null || role == null || !role.equals("ANALOGIC")) {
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

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
          crossorigin="anonymous">

    <link rel="stylesheet" href="css/style.css">

    <title>Laboratorio</title>
</head>

<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="admin-container">

        <div class="admin-header">
            <h1>Laboratorio</h1>
            <h3>Bienvenid@, <%=user.getFullname()%></h3>
        </div>

        <div class="admin-menu">

            <a href="SvLoanMaterial" class="admin-card">
                Registrar préstamo
            </a>

            <a href="SvViewLoanM" class="admin-card">
                Ver préstamos
            </a>

            <a href="SvUpdateLoan" class="admin-card">
                Cambiar préstamo
            </a>

            <a href="SvViewMaterials" class="admin-card">
                Consultar materiales
            </a>

        </div>

        <div class="logout-section">
            <a href="SvLogout" class="btn btn-danger">
                Cerrar sesión
            </a>
        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>