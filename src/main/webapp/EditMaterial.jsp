<%@page import="com.equipo1.entities.LabMaterial"%>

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
    <title>Modificar Material</title>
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
            <h1>Modificar Material de Laboratorio</h1>
        </div>

        <%
            String mensaje = (String) request.getAttribute("mensaje");
            String tipoMensaje = (String) request.getAttribute("tipoMensaje");

            if (mensaje != null) {
        %>
            <div class="alert alert-<%= tipoMensaje %>">
                <%= mensaje %>
            </div>
        <%
            }
        %>

        <div class="upload-card">

            <form action="SvEditMaterial" method="GET">

                <div class="mb-3">
                    <label class="form-label">
                        Ingrese ID del Material a buscar
                    </label>

                    <div class="input-group">
                        <input
                            type="number"
                            name="id_material_search"
                            class="form-control"
                            required>

                        <button
                            type="submit"
                            class="btn btn-primary">
                            Buscar
                        </button>
                    </div>
                </div>

            </form>

        </div>

        <%
            LabMaterial matToEdit =
                    (LabMaterial) request.getAttribute("matToEdit");

            if (matToEdit != null) {
        %>

        <div class="upload-card mt-4">

            <form action="SvEditMaterial" method="POST">

                <div class="mb-3">
                    <label class="form-label">ID Material</label>
                    <input
                        type="number"
                        name="id_material"
                        value="<%= matToEdit.getIdLabMaterial() %>"
                        class="form-control"
                        readonly>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Nombre del Material
                    </label>
                    <input
                        type="text"
                        name="name"
                        value="<%= matToEdit.getMaterialName() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Stock (Inventario)
                    </label>
                    <input
                        type="number"
                        name="stock"
                        value="<%= matToEdit.getStock() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Descripción
                    </label>
                    <input
                        type="text"
                        name="description"
                        value="<%= matToEdit.getDescription() %>"
                        class="form-control"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        Estatus
                    </label>
                    <input
                        type="text"
                        name="status"
                        value="<%= matToEdit.getStatus() %>"
                        class="form-control"
                        required>
                </div>

                <button
                    type="submit"
                    class="btn btn-primary">
                    Actualizar Material
                </button>

                <a href="Admin.jsp" class="btn btn-danger">
                    Cancelar
                </a>

            </form>

        </div>

        <%
            }
        %>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>