<%-- 
    Document   : ViewBooks
    Created on : 13 jun 2026, 1:29:29 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.equipo1.entities.Book" %>
<%@ page import="java.util.List" %>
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
<html>
<head>
    <title>Catálogo de Libros</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="container mt-4">

        <div class="admin-header">
            <h1>Catálogo de Libros</h1>
        </div>

        <div class="upload-card">

            <table class="table table-striped table-hover custom-table">

                <thead>
                    <tr>
                        <th>#</th>
                        <th>Título</th>
                        <th>Autor</th>
                        <th>Editorial</th>
                        <th>Edición</th>
                        <th>Stock</th>
                        <th>Estatus</th>
                    </tr>
                </thead>

                <tbody>

                    <%
                        List<Book> books =
                                (List<Book>) request.getAttribute("books");

                        if (books != null && !books.isEmpty()) {
                            for (Book b : books) {
                    %>

                    <tr>
                        <td><%= b.getIdBook() %></td>
                        <td><%= b.getTittle() %></td>
                        <td><%= b.getAuthor() %></td>
                        <td><%= b.getEditorial() %></td>
                        <td><%= b.getEdition() %></td>
                        <td><%= b.getStock() %></td>
                        <td><%= b.getStatus() %></td>
                    </tr>

                    <%
                            }
                        } else {
                    %>

                    <tr>
                        <td colspan="7" class="text-center">
                            No hay libros registrados
                        </td>
                    </tr>

                    <%
                        }
                    %>

                </tbody>

            </table>

        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>
