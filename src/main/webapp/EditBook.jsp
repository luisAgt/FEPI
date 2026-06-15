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
<%@page import="com.equipo1.entities.Book"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Modificar Libro</title>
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
        <h1>Modificar Libro</h1>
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

    <div class="upload-card mb-4">

        <h4>Buscar Libro</h4>

        <form action="SvEditBook" method="GET">

            <div class="input-group">

                <input
                    type="number"
                    name="id_book_search"
                    class="form-control"
                    placeholder="Ingrese ID del libro"
                    required>

                <button
                    type="submit"
                    class="btn btn-primary">
                    Buscar
                </button>

            </div>

        </form>

    </div>

    <%
        Book bookToEdit =
                (Book) request.getAttribute("bookToEdit");

        if (bookToEdit != null) {
    %>

    <div class="upload-card">

        <h4>Datos del Libro</h4>

        <form action="SvEditBook" method="POST">

            <div class="mb-3">
                <label class="form-label">ID Libro</label>

                <input
                    type="number"
                    name="id_book"
                    value="<%= bookToEdit.getIdBook() %>"
                    class="form-control"
                    readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Título</label>

                <input
                    type="text"
                    name="tittle"
                    value="<%= bookToEdit.getTittle() %>"
                    class="form-control"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">Editorial</label>

                <input
                    type="text"
                    name="editorial"
                    value="<%= bookToEdit.getEditorial() %>"
                    class="form-control"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">Edición</label>

                <input
                    type="number"
                    name="edition"
                    value="<%= bookToEdit.getEdition() %>"
                    class="form-control"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">Autor</label>

                <input
                    type="text"
                    name="author"
                    value="<%= bookToEdit.getAuthor() %>"
                    class="form-control"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">Stock</label>

                <input
                    type="number"
                    name="stock"
                    value="<%= bookToEdit.getStock() %>"
                    class="form-control"
                    min="0"
                    required>
            </div>

            <div class="mb-3">

                <label class="form-label">
                    Estatus Actual:
                    <strong><%= bookToEdit.getStatus() %></strong>
                </label>

                <select
                    name="status"
                    class="form-select"
                    required>

                    <option value="<%= bookToEdit.getStatus() %>">
                        Mantener estatus actual
                    </option>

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
                    class="btn btn-warning">
                    Actualizar Libro
                </button>

                <a
                    href="Admin.jsp"
                    class="btn btn-danger">
                    Cancelar
                </a>

            </div>

        </form>

    </div>

    <% } %>

</div>

<div class="escom-footer">
    <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
</div>
</body>
</html>