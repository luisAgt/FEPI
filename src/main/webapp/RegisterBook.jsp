<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
<!DOCTYPE html>
<html>
<head>
    <title>Registrar Libro</title>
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
        <h1>Registrar Nuevo Libro</h1>
    </div>

    <div class="upload-card">

        <form action="SvRegisterBook" method="POST">

            <div class="mb-3">
                <label class="form-label">Título del Libro</label>
                <input type="text"
                       name="tittle"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Editorial</label>
                <input type="text"
                       name="editorial"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Edición</label>
                <input type="number"
                       name="edition"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Autor</label>
                <input type="text"
                       name="author"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Stock disponible</label>
                <input type="number"
                       name="stock"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Estatus</label>
                <select name="status"
                        class="form-select"
                        required>
                    <option value="DISPONIBLE">Disponible</option>
                    <option value="AGOTADO">Agotado</option>
                    <option value="MANTENIMIENTO">En mantenimiento</option>
                </select>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-success">
                    Guardar Libro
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

</body>
</html>