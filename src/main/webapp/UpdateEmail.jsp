<%-- 
    Document   : UpdateEmail
    Created on : 10 jun 2026, 1:42:07 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (user == null || role == null || !role.equals("ROL_AQUI")) {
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
    <title>Modificar Correo</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="container mt-4">

        <div class="admin-header">
            <h1>Modificar Correo</h1>
            <h3>Actualización de correo institucional</h3>
        </div>

        <% String mensaje = (String) request.getAttribute("mensaje");
           String tipoMensaje = (String) request.getAttribute("tipoMensaje");

           if (mensaje != null) { %>

            <div class="alert <%= "success".equals(tipoMensaje)
                    ? "alert-success"
                    : "alert-danger" %>">
                <%= mensaje %>
            </div>

        <% } %>

        <div class="upload-card">

            <h4>Datos de Actualización</h4>

            <form action="SvUpdateEmail" method="POST">

                <div class="mb-3">

                    <label class="form-label">
                        Nuevo Correo
                    </label>

                    <input
                        type="email"
                        name="newEmail"
                        class="form-control"
                        placeholder="Ingrese el nuevo correo"
                        required>

                </div>

                <div class="mb-4">

                    <label class="form-label">
                        Confirmar Contraseña
                    </label>

                    <input
                        type="password"
                        name="password"
                        class="form-control"
                        placeholder="Ingrese su contraseña"
                        required>

                </div>

                <div class="d-flex gap-2">

                    <button
                        type="submit"
                        class="btn btn-primary">
                        Actualizar Correo
                    </button>

                    <a
                        href="Student.jsp"
                        class="btn btn-danger">
                        Cancelar
                    </a>

                </div>

            </form>

        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>