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
    <title>Modificar Usuario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="login-body">

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="login-container">

        <div class="login-card" style="max-width: 800px; width: 100%;">

            <h1 class="logo-title">ACCESCOM</h1>
            <h2 class="login-title">Modificar Usuario</h2>

            <% String mensaje = (String) request.getAttribute("mensaje");
               String tipoMensaje = (String) request.getAttribute("tipoMensaje");
               if (mensaje != null) { %>

                <div class="alert <%= "success".equals(tipoMensaje) ? "alert-success" : "alert-danger" %>">
                    <%= mensaje %>
                </div>

            <% } %>

            <form action="SvEditUser" method="GET" class="mb-4">

                <label class="form-label">
                    Ingrese ID (Boleta/Matrícula) a buscar
                </label>

                <div class="input-group">
                    <input
                        type="number"
                        name="id_user_search"
                        class="form-control"
                        required>

                    <button type="submit" class="btn btn-primary">
                        Buscar
                    </button>
                </div>

            </form>

            <%
                Users userToEdit =
                        (Users) request.getAttribute("userToEdit");

                if (userToEdit != null) {
            %>

            <hr>

            <form action="SvEditUser" method="POST">

                <div class="mb-3">
                    <label class="form-label">ID Usuario</label>

                    <input
                        type="number"
                        name="id_user"
                        value="<%= userToEdit.getIdUser() %>"
                        class="form-control"
                        readonly>
                </div>

                <div class="mb-3">
                    <label class="form-label">Nombre Completo</label>

                    <input
                        type="text"
                        name="fullname"
                        value="<%= userToEdit.getFullname() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Fecha de Nacimiento
                    </label>

                    <input
                        type="date"
                        name="birthdate"
                        value="<%= userToEdit.getBirthdate() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Correo Electrónico
                    </label>

                    <input
                        type="email"
                        name="email"
                        value="<%= userToEdit.getEmail() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Nombre de Usuario
                    </label>

                    <input
                        type="text"
                        name="username"
                        value="<%= userToEdit.getUsername() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Contraseña
                    </label>

                    <input
                        type="text"
                        name="password"
                        value="<%= userToEdit.getPassword() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">

                    <label class="form-label">
                        Rol actual:
                        <strong><%= userToEdit.getRole() %></strong>
                    </label>

                    <select
                        name="role"
                        class="form-select"
                        required>

                        <option value="<%= userToEdit.getRole() %>">
                            Mantener rol actual
                        </option>

                        <option value="ADMIN">
                            Administrador (ADMIN)
                        </option>

                        <option value="STUDENT">
                            Estudiante (STUDENT)
                        </option>

                        <option value="PROFESSOR">
                            Profesor (PROFESSOR)
                        </option>

                        <option value="EXECUTIVE">
                            Ejecutivo (EXECUTIVE)
                        </option>

                        <option value="LIBRARIAN">
                            Bibliotecario (LIBRARIAN)
                        </option>

                        <option value="ANALOGIC">
                            Laboratorista (ANALOGIC)
                        </option>

                    </select>

                </div>

                <div class="d-grid gap-2">

                    <button
                        type="submit"
                        class="btn btn-warning">

                        Actualizar Usuario

                    </button>

                    <a
                        href="Admin.jsp"
                        class="btn btn-danger">

                        Cancelar

                    </a>

                </div>

            </form>

            <% } %>

        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>