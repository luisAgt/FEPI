<%-- 
    Document   : SchoolAccess
    Created on : 20 may 2026, 5:14:17 p.m.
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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <title>School Access</title>
</head>

<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <% String mensaje = (String) request.getAttribute("mensaje");
       String tipoMensaje = (String) request.getAttribute("tipoMensaje");
       if (mensaje != null) { %>

    <div class="container mt-3">
        <div class="alert <%= "success".equals(tipoMensaje) ? "alert-success" : "alert-danger" %>">
            <%= mensaje %>
        </div>
    </div>

    <% } %>

    <div class="admin-container">

        <div class="admin-header">
            <h1>Control de Acceso</h1>
            <h3>Registro de entrada y salida</h3>
        </div>

        <div class="upload-card">

            <form action="SvSchoolAccess" method="POST">

                <div class="mb-3">
                    <label class="form-label">Boleta</label>
                    <input
                        type="text"
                        name="boleta"
                        id="boletaInput"
                        class="form-control"
                        placeholder="Escanea tu Boleta"
                        value="${boleta}"
                        autofocus
                        autocomplete="off">
                </div>

                <div class="mb-3">
                    <label class="form-label">Estatus</label>
                    <input
                        type="text"
                        name="status"
                        class="form-control"
                        placeholder="Estatus"
                        readonly>
                </div>

                <div class="mb-3">
                    <label class="form-label">Nombre Completo</label>
                    <input
                        type="text"
                        name="fullname"
                        class="form-control"
                        readonly
                        value="${fullname}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Fecha de acceso</label>
                    <input
                        type="text"
                        name="date_a"
                        class="form-control"
                        readonly
                        value="${date_a}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Tipo de acceso</label>
                    <input
                        type="text"
                        name="access"
                        class="form-control"
                        readonly
                        value="${access}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Puerta de acceso</label>
                    <input
                        type="text"
                        name="gate"
                        class="form-control"
                        readonly
                        value="${gate}">
                </div>

            </form>

        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

    <script>
        const boletaInput = document.getElementById("boletaInput");

        boletaInput.addEventListener("keypress", function(e) {
            if (e.key === "Enter") {
                e.preventDefault();
                this.form.submit();
            }
        });

        window.onload = () => boletaInput.focus();
    </script>

</body>
</html>