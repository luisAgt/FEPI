<%@page import="com.equipo1.entities.Users"%>
<%@page import="com.equipo1.entities.LabMaterial"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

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

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <title>Laboratorio</title>
</head>

<body>

<div class="escom-header">
    <h1>ACCESCOM</h1>
    <p>Escuela Superior de Cómputo - IPN</p>
</div>

<div class="container mt-4">

    <% String mensaje = (String) request.getAttribute("mensaje");
       String tipoMensaje = (String) request.getAttribute("tipoMensaje");
       if (mensaje != null) { %>

        <div class="alert alert-<%= "success".equals(tipoMensaje) ? "success" : "danger" %>">
            <%= mensaje %>
        </div>

    <% } %>

    <div class="admin-header">
        <h1>Préstamo de Material de Laboratorio</h1>
    </div>

    <div class="upload-card">

        <form action="SvLoanMaterial" method="POST">

            <div class="mb-3">
                <label class="form-label">Boleta</label>

                <input
                    type="text"
                    name="boleta"
                    id="boleta"
                    class="form-control"
                    placeholder="Escanea tu credencial"
                    required>
            </div>

            <div class="mb-3">
                <button
                    type="button"
                    onclick="searchStudent()"
                    class="btn btn-secondary">
                    Buscar
                </button>
            </div>

            <div class="mb-3">
                <label class="form-label">Nombre Completo</label>

                <input
                    type="text"
                    id="fullname"
                    name="fullname"
                    class="form-control"
                    readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Correo Electrónico</label>

                <input
                    type="text"
                    id="email"
                    name="email"
                    class="form-control"
                    readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Estatus</label>

                <input
                    type="text"
                    name="status"
                    value="Activo"
                    class="form-control"
                    required>
            </div>

            <div class="mb-3">
                <label class="form-label">Fecha de entrega</label>

                <input
                    type="date"
                    name="loan_date"
                    id="loan_date"
                    class="form-control"
                    readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">Fecha de devolución</label>

                <input
                    type="date"
                    name="return_date"
                    class="form-control">
            </div>

            <div class="mb-3">

                <label class="form-label">
                    Material de Laboratorio
                </label>

                <select
                    name="id_lab_material"
                    class="form-select">

                    <%
                        List<LabMaterial> materials =
                                (List<LabMaterial>) request.getAttribute("materials");

                        if (materials != null) {
                            for (LabMaterial m : materials) {
                    %>

                    <option value="<%= m.getIdLabMaterial()%>">
                        <%= m.getMaterialName()%>
                    </option>

                    <%
                            }
                        }
                    %>

                </select>

            </div>

            <button type="submit" class="btn btn-primary w-100">
                Registrar Préstamo
            </button>

        </form>

    </div>

</div>

<div class="escom-footer">
    <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
</div>

<script>
function searchStudent() {

    var boleta =
        document.getElementById("boleta").value.trim();

    if (boleta === "") {
        alert("Ingresa una boleta");
        return;
    }

    fetch(
        "SvGetBoleta?boleta=" +
        encodeURIComponent(boleta)
    )
    .then(res => res.json())
    .then(data => {

        if (data.found) {

            document.getElementById("fullname").value =
                data.fullname;

            document.getElementById("email").value =
                data.email;

        } else {

            document.getElementById("fullname").value =
                "No encontrado";

            document.getElementById("email").value = "";

            alert(
                "No existe alumno con esa boleta"
            );
        }
    })
    .catch(() => {
        alert(
            "Error al conectar con el servidor"
        );
    });
}
</script>

</body>
</html>