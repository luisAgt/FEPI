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
</head>
<body class="container mt-5">
    <h2>Registrar Nuevo Usuario</h2>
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
    <form action="SvRegisterUser" method="POST">
        <div class="mb-3">
            <label>Nombre Completo:</label>
            <input type="text" name="fullname" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Fecha de Nacimiento:</label>
            <input type="date" name="birthdate" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Correo Electrónico:</label>
            <input type="email" name="email" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Nombre de Usuario (Username):</label>
            <input type="text" name="username" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Contraseña:</label>
            <input type="password" name="password" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Rol en el Sistema:</label>
            <select name="role" class="form-select" id="role" required onchange="toggleBoleta()">
                <option value="ADMIN">Administrador (ADMIN)</option>
                <option value="STUDENT">Estudiante (STUDENT)</option>
                <option value="PROFESSOR">Profesor (PROFESSOR)</option>
                <option value="EXECUTIVE">Ejecutivo (EXECUTIVE)</option>
                <option value="LIBRARIAN">Bibliotecario (LIBRARIAN)</option>
                <option value="ANALOGIC">Laboratorista (ANALOGIC)</option>
            </select>
        </div>
         <div class="mb-3" id="boletaDiv" style="display:none;">
                    <label>Boleta:</label>
                    <input type="text" name="boleta" id="boleta" class="form-control">
                </div>
                <div class="mb-3" id="carrerDiv" style="display:none;">
            <label>Carrera:</label>
            <select name="carrer" id="carrer" class="form-select">
                <option value="ISC">Ing. en Sistemas Computacionales</option>
                <option value="IIA">Ing. en Inteligencia Artificial</option>
                <option value="LCD">Lic. en Ciencia de Datos</option>
            </select>
        </div>
        <div class="mb-3" id="boletaPrDiv" style="display:none;">
            <label>Número de empleado (Boleta Profesor):</label>
            <input type="text" name="boleta_pr" id="boleta_pr" class="form-control">
        </div>
        
        <button type="submit" class="btn btn-primary">Guardar</button>
        <a href="Admin.jsp" class="btn btn-danger">Cancelar</a>
    </form>
    
  <script>
function toggleBoleta() {

    console.log("Funcion en ejecucion");

    var role = document.getElementById("role").value;
    var boletaDiv = document.getElementById("boletaDiv");
    var boletaPrDiv = document.getElementById("boletaPrDiv");
    var carrerDiv = document.getElementById("carrerDiv");

    console.log("Rol seleccionado:", role);

    boletaDiv.style.display = "none";
    boletaPrDiv.style.display = "none";
    carrerDiv.style.display = "none";
    
    document.getElementById("boleta").removeAttribute("required");
    document.getElementById("boleta_pr").removeAttribute("required");
    if (role === "STUDENT") {
        boletaDiv.style.display = "block";
        carrerDiv.style.display = "block";
        document.getElementById("boleta").setAttribute("required", "required");
    }
    else if (role === "PROFESSOR") {
        boletaPrDiv.style.display = "block";
        document.getElementById("boleta_pr").setAttribute("required", "required");
    }
}
</script>
</body>
</html>