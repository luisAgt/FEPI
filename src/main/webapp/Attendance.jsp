<%-- 
    Document   : Attendance
    Created on : 20 may 2026, 5:13:50 p.m.
    Author     : XPxTBxLLX
--%>
<%@page import="com.equipo1.entities.Users"%>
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
    response.setDateHeader("Expires", 0);;
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
         <link rel="stylesheet" href="css/style.css">
        <title>JSP Page</title>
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
        <div class="login-container">
            <form method="POST" action="SvAttendance">
                
                <h1 class =" logo-tittle">ACCESCOM</h1>
                <h2 class =" logo-tittle">Registro de asistencias</h2>
                
                <input type="text" name="boleta" placeholder="Escanea tu boleta para verificar asistencias" autofocus autocomplete="off"
                                      onkeydown="if(event.key==='Enter'){ document.getElementById('formAttendance').submit(); }">            
             </form>
        </div>
    </body>
</html>
