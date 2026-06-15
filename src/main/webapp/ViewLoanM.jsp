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
    <link rel="stylesheet" 
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/style.css">

</head>
<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="container mt-4">

        <div class="admin-header">
            <h1>Préstamos de Material</h1>
            <h3>Consulta de préstamos registrados</h3>
        </div>

        <div class="mb-4 text-center">
            <a href="LoanMaterial.jsp" class="btn btn-primary">
                + Nuevo Préstamo
            </a>
        </div>

        <div class="custom-table">

            <table class="table table-hover mb-0">

                <thead>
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
                    List<LoanMaterial> loans =
                            (List<LoanMaterial>) request.getAttribute("loans");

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

                        <td>
                        <%
                        String status = loan.getStatus();

                        if(status.equalsIgnoreCase("ACTIVO")){
                        %>
                            <span class="badge bg-success">ACTIVO</span>
                        <%
                        }else if(status.equalsIgnoreCase("DEVUELTO")){
                        %>
                            <span class="badge bg-primary">DEVUELTO</span>
                        <%
                        }else{
                        %>
                            <span class="badge bg-danger"><%= status %></span>
                        <%
                        }
                        %>
                        </td>

                    </tr>

                <%
                        }
                    } else {
                %>

                    <tr>
                        <td colspan="7" class="text-center p-4">
                            No hay préstamos registrados
                        </td>
                    </tr>

                <%
                    }
                %>

                </tbody>

            </table>

        </div>

        <div class="text-center mt-4">
            <a href="Analogic.jsp" class="btn btn-secondary">
                Regresar
            </a>
        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>
