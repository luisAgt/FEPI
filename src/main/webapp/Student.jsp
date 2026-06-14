<%-- 
    Document   : Student.jsp
    Created on : 23 may 2026, 5:38:49 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%
   Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (user == null || role == null || !role.equals("ROL_AQUI")) {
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
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <title>JSP Page Student</title>
    </head>
    <body>
       <div class="admin-container">

    <div class="admin-header">
        <h1>Portal del Estudiante</h1>
        <h2>Bienvenid@, <%=user.getFullname()%></h2>
    </div>

    <div class="admin-menu">

        <a href="SvSubjects" class="admin-card">
            Ver materias inscritas
        </a>

        <a href="SvAttendance" class="admin-card">
            Ver asistencias
        </a>

        <a href="SvUpdateEmail" class="admin-card">
            Modificar correo
        </a>

    </div>

    <div class="logout-section">
        <a href="SvLogout" class="btn btn-primary">
            Cerrar sesión
        </a>
    </div>

</div>
    </body>
</html>
