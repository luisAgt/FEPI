<%-- 
    Document   : LoanMaterial
    Created on : 20 may 2026, 5:13:30 p.m.
    Author     : XPxTBxLLX
--%>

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
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <title>LABORATORIO</title>
</head>
<body>
    <div>
        <% String mensaje = (String) request.getAttribute("mensaje");
       String tipoMensaje = (String) request.getAttribute("tipoMensaje");
       if (mensaje != null) { %>
        <div style="padding:10px; margin:10px 0; border-radius:5px;
             background-color: <%= "success".equals(tipoMensaje) ? "#d4edda" : "#f8d7da" %>;
             color: <%= "success".equals(tipoMensaje) ? "#155724" : "#721c24" %>;">
            <%= mensaje %>
        </div>
    <% } %>
    </div>
    <form action="SvLoanMaterial" method="POST" class="form">
        <div>
        <input type="text" name="boleta" id="boleta" placeholder="ESCANEA TU CREDENCIAL" required><br><br>
        <button type="button" onclick="searchStudent()">Buscar</button>
        <input type="text" placeholder="Nombre Completo" readonly id="fullname" name="fullname"><br><br>
        <input type="text" placeholder="Correo electronico" readonly id="email" name="email"><br><br>
        <input type="text" name="status" placeholder="Estatus" value="Activo" required><br><br>
        </div>
        <div>
            <label>Fecha de entrega: </label>
            <input type="date" name="loan_date" id="loan_date" readonly>
        <label>Fecha de devolución:</label>
        <input type="date" name="return_date" placeholder="Fecha de devolución"><br><br>

        <select name="id_lab_material" class="form-select">
            <%
                List<LabMaterial> materials = (List<LabMaterial>) request.getAttribute("materials");
                if (materials != null) {
                    for (LabMaterial m : materials) {
            %>
            <option value="<%= m.getIdLabMaterial()%>"><%= m.getMaterialName()%></option>
            <%  } } %>
        </select>

        <button type="submit" class="btn btn-primary">Enviar</button>
        </div>
    </form>
        <script>
function searchStudent() {
    var boleta = document.getElementById("boleta").value.trim();
    if (boleta === "") {
        alert("Ingresa una boleta");
        return;
    }

    fetch("SvGetBoleta?boleta=" + encodeURIComponent(boleta))
        .then(res => res.json())
        .then(data => {
            if (data.found) {
                document.getElementById("fullname").value = data.fullname;
                document.getElementById("email").value = data.email;
            } else {
                document.getElementById("fullname").value = "No encontrado";
                document.getElementById("email").value = "";
                alert("No existe alumno con esa boleta");
            }
        })
        .catch(() => {
            alert("Error al conectar con el servidor");
        });
}
</script>
</body>
</html>
