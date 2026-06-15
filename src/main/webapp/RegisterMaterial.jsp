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
    <title>Registrar Material</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="escom-header">
    <h1>ACCESCOM</h1>
    <p>Escuela Superior de Cómputo - IPN</p>
</div>

<div class="container mt-4">

    <div class="admin-header">
        <h1>Registrar Nuevo Material</h1>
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

        <form action="SvRegisterMaterial" method="POST">

            <div class="mb-3">
                <label class="form-label">
                    Nombre del Material
                </label>
                <input
                    type="text"
                    name="name"
                    class="form-control"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">
                    Stock Inicial
                </label>
                <input
                    type="number"
                    name="stock"
                    class="form-control"
                    min="0"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">
                    Descripción
                </label>
                <input
                    type="text"
                    name="description"
                    class="form-control"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">
                    Estatus
                </label>
                <select
                    name="status"
                    class="form-select"
                    required>

                    <option value="DISPONIBLE">
                        Disponible
                    </option>

                    <option value="AGOTADO">
                        Agotado
                    </option>

                    <option value="MANTENIMIENTO">
                        En mantenimiento
                    </option>

                </select>
            </div>

            <div class="d-flex gap-2">

                <button
                    type="submit"
                    class="btn btn-success">
                    Guardar Material
                </button>

                <a
                    href="Admin.jsp"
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