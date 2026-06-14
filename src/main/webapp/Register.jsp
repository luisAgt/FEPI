<%-- 
    Document   : Register
    Created on : 28 may 2026, 4:55:42 a.m.
    Author     : XPxTBxLLX
--%>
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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <title name=" school_access">School Access</title>
</head>
<body >
    
    <h1><---------A C C E S C O M---------></h1>
                  <h2>Registro de usuarios</h2>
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
    <div>
        <form action="SvRegister" method="POST">
            <div>
                <input type="text" name="qr" id="qrInput" placeholder="ESCANEA TU CREDENCIAL" autofocus  value ="" autocomplete="off"><br><br>               
            </div>       
        </form>
    </div>
    
        <script>
        
                    const qrInput = document.getElementById('qrInput');

                    qrInput.addEventListener("keypress", function(event){
                        if(event.key === "Enter"){
                            event.preventDefault();

                            this.form.submit();
                        }

                    });

                    window.onload = function() {
                        qrInput.focus();
                    }

        </script>

</body>
</html>
