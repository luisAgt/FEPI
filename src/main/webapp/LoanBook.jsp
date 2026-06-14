<%-- 
    Document   : LoanBook
    Created on : 20 may 2026, 10:14:37 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%@page import="com.equipo1.entities.Book"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (user == null || role == null || !role.equals("LIBRARIAN")) {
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
    <title>BIBLIOTECA</title>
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
    <form action="SvLoanBook" method="POST" class="form">
        <div>
            <input type="text" name="id_user" id="qrInput" placeholder="ESCANEA TU CREDENCIAL" autofocus><br><br>
            <button type="button" onclick="searchStudent()">Buscar</button>
            <input type="text" placeholder="Nombre Completo" readonly autofocus id="qrInput"><br><br>
            <input type="text" placeholder="Boleta" readonly autofocus id="qrInput"><br><br>
        </div>
        <div>
            <input type="text" name="status" placeholder="Estatus" ><br><br>
            <input type="text" name="loan_date" placeholder="Fecha de emision" readonly ><br><br>
            <input type="date" name="return_date" placeholder="Fecha de devolución"><br><br>
            <select name = "id_book">
                <%
                    List<Book> books = (List<Book>) request.getAttribute("books");
                    if(books != null){
                        for (Book b : books){
                            System.out.println(b.getTittle());
                %>
                <option value="<%= b.getIdBook()%>">
                    <%= b.getTittle() %>
                </option>
                <%  
                        }
                    }
                %>
            </select>
        </div>
        
        <div>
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