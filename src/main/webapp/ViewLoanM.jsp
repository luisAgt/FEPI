<%-- 
    Document   : ViewLoanM
    Created on : 13 jun 2026, 1:10:50 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.equipo1.entities.LoanMaterial" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
<html>
<head>
    <title>Préstamos de Material</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="p-4">
    <h2>Préstamos de Material de Laboratorio</h2>
    <a href="LoanMaterial.jsp" class="btn btn-primary mb-3">Nuevo Préstamo</a>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th># Préstamo</th>
                <th>Material</th>
                <th>Usuario</th>
                <th>Correo</th>
                <th>Fecha Préstamo</th>
                <th>Fecha Devolución</th>
                <th>Estatus</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<LoanMaterial> loans = (List<LoanMaterial>) request.getAttribute("loans");
                if (loans != null && !loans.isEmpty()) {
                    for (LoanMaterial loan : loans) {
            %>
            <tr>
                <td><%= loan.getIdLoanMaterial() %></td>
                <td><%= loan.getIdLabMaterial().getMaterialName() %></td>
                <td><%= loan.getIdUser().getFullname() %></td>
                <td><%= loan.getIdUser().getEmail() %></td>
                <td><%= loan.getLoanDate() %></td>
                <td><%= loan.getReturnDate() %></td>
                <td><%= loan.getStatus() %></td>
            </tr>
            <%  }
                } else { %>
            <tr>
                <td colspan="7" class="text-center">No hay préstamos registrados</td>
            </tr>
            <% } %>
        </tbody>
    </table>
</body>
</html>
