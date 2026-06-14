<%-- 
    Document   : Executive
    Created on : 24 may 2026, 3:39:37 a.m.
    Author     : XPxTBxLLX
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.equipo1.entities.Users"%>
<%@page import="java.util.List"%>
<%
    Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (user == null || role == null || !role.equals("EXECUTIVE")) {
        response.sendRedirect("Login.jsp");
        return;
    }

    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Ejecutivo</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="p-4">
    <h2>Bienvenid@, <%= user.getFullname() %></h2>
    <a href="SvLogout" class="btn btn-danger btn-sm mb-4">Cerrar sesión</a>

    <%-- Mensaje de error si existe --%>
    <% String msg = (String) request.getAttribute("mensaje");
       if (msg != null) { %>
    <div class="alert alert-<%= request.getAttribute("tipoMensaje") %>"><%= msg %></div>
    <% } %>

    <%-- Usuarios --%>
    <h4 class="mt-3">Usuarios Registrados</h4>
    <div class="row g-3 mb-4">
        <div class="col-md-3">
            <div class="card text-white bg-primary text-center p-3">
                <h6>Estudiantes</h6>
                <h2><%= request.getAttribute("totalStudents") %></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-success text-center p-3">
                <h6>Profesores</h6>
                <h2><%= request.getAttribute("totalProfessors") %></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-warning text-center p-3">
                <h6>Laboratoristas</h6>
                <h2><%= request.getAttribute("totalAnalogic") %></h2>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-secondary text-center p-3">
                <h6>Bibliotecarios</h6>
                <h2><%= request.getAttribute("totalLibrarians") %></h2>
            </div>
        </div>
    </div>

    <%-- Asistencias --%>
    <h4>Asistencias</h4>
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card text-center p-3 border-primary">
                <h6>Hoy</h6>
                <h2><%= request.getAttribute("attendanceToday") %></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-center p-3 border-success">
                <h6>Este mes</h6>
                <h2><%= request.getAttribute("attendanceThisMonth") %></h2>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-center p-3 border-warning">
                <h6>Este año</h6>
                <h2><%= request.getAttribute("attendanceThisYear") %></h2>
            </div>
        </div>
    </div>

    <%-- Préstamos activos --%>
    <h4>Préstamos Activos</h4>
    <div class="row g-3 mb-4">
        <div class="col-md-6">
            <div class="card text-center p-3 border-info">
                <h6>Libros</h6>
                <h2><%= request.getAttribute("activeLoanBooks") %></h2>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card text-center p-3 border-danger">
                <h6>Materiales</h6>
                <h2><%= request.getAttribute("activeLoanMaterials") %></h2>
            </div>
        </div>
    </div>

    <%-- Accesos --%>
    <h4>Accesos</h4>
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card text-center p-3 border-dark">
                <h6>Hoy</h6>
                <h2><%= request.getAttribute("accessToday") %></h2>
            </div>
        </div>
    </div>

    <%-- Top libros --%>
    <div class="row mb-4">
        <div class="col-md-6">
            <h4>Libros más solicitados</h4>
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr><th>Título</th><th>Préstamos</th></tr>
                </thead>
                <tbody>
                    <% List<Object[]> topBooks = (List<Object[]>) request.getAttribute("topBooks");
                       if (topBooks != null) for (Object[] row : topBooks) { %>
                    <tr>
                        <td><%= row[0] %></td>
                        <td><%= row[1] %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <%-- Top materiales --%>
        <div class="col-md-6">
            <h4>Materiales más solicitados</h4>
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr><th>Material</th><th>Préstamos</th></tr>
                </thead>
                <tbody>
                    <% List<Object[]> topMaterials = (List<Object[]>) request.getAttribute("topMaterials");
                       if (topMaterials != null) for (Object[] row : topMaterials) { %>
                    <tr>
                        <td><%= row[0] %></td>
                        <td><%= row[1] %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <%-- Reportes --%>
    <h4>Reportes</h4>
    <div class="d-flex gap-2">
        <a href="SvReportPDF" class="btn btn-danger">Descargar PDF</a>
        <a href="SvReportExcel" class="btn btn-success">Descargar Excel</a>
    </div>
<div class="logout-section">
            <a href="SvLogout" class="btn btn-danger">
                Cerrar sesión
            </a>
        </div>
</body>
</html>