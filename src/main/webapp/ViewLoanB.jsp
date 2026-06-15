<%-- 
    Document   : ViewLoanB
    Created on : 13 jun 2026, 1:12:52 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.equipo1.entities.LoanBook" %>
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
    <title>Préstamos de Libros</title>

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
        <h1>Préstamos de Libros</h1>
    </div>

    <div class="mb-3">
        <a href="LoanBook.jsp" class="btn btn-primary">
            Nuevo Préstamo
        </a>
    </div>

    <table class="table table-striped table-hover custom-table">
        <thead>
            <tr>
                <th># Préstamo</th>
                <th>Título</th>
                <th>Autor</th>
                <th>Edición</th>
                <th>Usuario</th>
                <th>Correo</th>
                <th>Fecha Préstamo</th>
                <th>Fecha Devolución</th>
                <th>Estatus</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<LoanBook> loans = (List<LoanBook>) request.getAttribute("loans");
                if (loans != null && !loans.isEmpty()) {
                    for (LoanBook loan : loans) {
            %>
            <tr>
                <td><%= loan.getIdLoanBook() %></td>
                <td><%= loan.getIdBook().getTittle() %></td>
                <td><%= loan.getIdBook().getAuthor() %></td>
                <td><%= loan.getIdBook().getEdition() %></td>
                <td><%= loan.getIdUser().getFullname() %></td>
                <td><%= loan.getIdUser().getEmail() %></td>
                <td><%= loan.getLoanDate() %></td>
                <td><%= loan.getReturnDate() %></td>
                <td><%= loan.getStatus() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="9" class="text-center">
                    No hay préstamos registrados
                </td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>

</div>

<div class="escom-footer">
    <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
</div>

</body>
</html>