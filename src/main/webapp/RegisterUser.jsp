<%@page import="com.equipo1.entities.Users"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
<!DOCTYPE html>
<html>
<head>
    <title>Registrar Usuario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="login-body">

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="login-container">

        <div class="login-card" style="max-width: 700px; width: 100%;">

            <h1 class="logo-title">ACCESCOM</h1>
            <h2 class="login-title">Registro de Usuarios</h2>

            <% String mensaje = (String) request.getAttribute("mensaje");
               String tipoMensaje = (String) request.getAttribute("tipoMensaje");
               if (mensaje != null) { %>

                <div class="alert <%= "success".equals(tipoMensaje) ? "alert-success" : "alert-danger" %>">
                    <%= mensaje %>
                </div>

            <% } %>

            <form action="SvRegisterUser" method="POST">

                <div class="mb-3">
                    <label class="form-label">Nombre Completo</label>
                    <input type="text" name="fullname" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Fecha de Nacimiento</label>
                    <input type="date" name="birthdate" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Correo Electrónico</label>
                    <input type="email" name="email" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Nombre de Usuario</label>
                    <input type="text" name="username" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Contraseña</label>
                    <input type="password" name="password" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Rol en el Sistema</label>

                    <select
                        name="role"
                        class="form-select"
                        id="role"
                        required
                        onchange="toggleBoleta()">

                        <option value="ADMIN">Administrador (ADMIN)</option>
                        <option value="STUDENT">Estudiante (STUDENT)</option>
                        <option value="PROFESSOR">Profesor (PROFESSOR)</option>
                        <option value="EXECUTIVE">Ejecutivo (EXECUTIVE)</option>
                        <option value="LIBRARIAN">Bibliotecario (LIBRARIAN)</option>
                        <option value="ANALOGIC">Laboratorista (ANALOGIC)</option>

                    </select>
                </div>

                <div class="mb-3" id="boletaDiv" style="display:none;">
                    <label class="form-label">Boleta</label>
                    <input type="text" name="boleta" id="boleta" class="form-control">
                </div>

                <div class="mb-3" id="carrerDiv" style="display:none;">
                    <label class="form-label">Carrera</label>

                    <select name="carrer" id="carrer" class="form-select">
                        <option value="ISC">Ing. en Sistemas Computacionales</option>
                        <option value="IIA">Ing. en Inteligencia Artificial</option>
                        <option value="LCD">Lic. en Ciencia de Datos</option>
                    </select>
                </div>

                <div class="mb-3" id="boletaPrDiv" style="display:none;">
                    <label class="form-label">Número de empleado</label>
                    <input type="text" name="boleta_pr" id="boleta_pr" class="form-control">
                </div>

                <div class="d-grid gap-2">

                    <button type="submit" class="btn btn-primary">
                        Guardar Usuario
                    </button>

                    <a href="Admin.jsp" class="btn btn-danger">
                        Cancelar
                    </a>

                </div>

            </form>

        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

    <script>
        function toggleBoleta() {

            var role = document.getElementById("role").value;
            var boletaDiv = document.getElementById("boletaDiv");
            var boletaPrDiv = document.getElementById("boletaPrDiv");
            var carrerDiv = document.getElementById("carrerDiv");

            boletaDiv.style.display = "none";
            boletaPrDiv.style.display = "none";
            carrerDiv.style.display = "none";

            document.getElementById("boleta").removeAttribute("required");
            document.getElementById("boleta_pr").removeAttribute("required");

            if (role === "STUDENT") {
                boletaDiv.style.display = "block";
                carrerDiv.style.display = "block";
                document.getElementById("boleta").setAttribute("required", "required");
            } else if (role === "PROFESSOR") {
                boletaPrDiv.style.display = "block";
                document.getElementById("boleta_pr").setAttribute("required", "required");
            }
        }

        window.onload = toggleBoleta;
    </script>

</body>
</html>