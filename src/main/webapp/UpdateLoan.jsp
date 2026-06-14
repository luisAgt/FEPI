<%-- 
    Document   : UpdateLoan
    Created on : 14 jun 2026, 1:50:39 a.m.
    Author     : XPxTBxLLX
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.equipo1.entities.Users"%>
<%@page import="com.equipo1.entities.LoanBook"%>
<%@page import="com.equipo1.entities.LoanMaterial"%>
<%@page import="java.util.List"%>
<%
    Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null || role == null ||( !role.equals("LIBRARIAN") && !role.equals("ANALOGIC"))) {
        response.sendRedirect("Login.jsp");
        return;
    }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    List<LoanBook> loanBooks         = (List<LoanBook>)     request.getAttribute("loanBooks");
    List<LoanMaterial> loanMaterials = (List<LoanMaterial>) request.getAttribute("loanMaterials");
    String boleta = (String) request.getAttribute("boleta");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Actualizar Estatus de Préstamo</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="p-4">
    <h2>Actualizar Estatus de Préstamo</h2>

    <%-- Buscador --%>
    <form action="SvUpdateLoan" method="GET" class="d-flex gap-2 mb-4">
        <input type="text" name="boleta" class="form-control w-25"
               placeholder="Boleta del estudiante"
               value="<%= boleta != null ? boleta : "" %>" required>
        <button type="submit" class="btn btn-primary">Buscar</button>
    </form>

    <% String msg = (String) request.getAttribute("mensaje");
       if (msg != null) { %>
    <div class="alert alert-<%= request.getAttribute("tipoMensaje") %>"><%= msg %></div>
    <% } %>

    <% if (loanBooks != null) { %>

    <%-- Préstamos de libros --%>
    <% if("LIBRARIAN".equals(role)){%>
    <h4>Préstamos de Libros</h4>
    <% if (loanBooks.isEmpty()) { %>
        <p class="text-muted">No hay préstamos de libros para esta boleta.</p>
    <% } else { %>
    <table class="table table-bordered table-striped mb-4">
        <thead class="table-dark">
            <tr>
                <th>#</th><th>Libro</th><th>Fecha Préstamo</th>
                <th>Fecha Devolución</th><th>Estatus Actual</th><th>Cambiar Estatus</th>
            </tr>
        </thead>
        <tbody>
            <% for (LoanBook lb : loanBooks) { %>
            <tr>
                <td><%= lb.getIdLoanBook() %></td>
                <td><%= lb.getIdBook().getTittle() %></td>
                <td><%= lb.getLoanDate() %></td>
                <td><%= lb.getReturnDate() %></td>
                <td><%= lb.getStatus() %></td>
                <td>
                    <form action="SvUpdateLoan" method="POST" class="d-flex gap-2">
                        <input type="hidden" name="tipo"   value="book">
                        <input type="hidden" name="id"     value="<%= lb.getIdLoanBook() %>">
                        <input type="hidden" name="boleta" value="<%= boleta %>">
                        <select name="status" class="form-select form-select-sm">
                            <option value="ACTIVE"   <%= "ACTIVE".equals(lb.getStatus())   ? "selected" : "" %>>Activo</option>
                            <option value="LATE"     <%= "LATE".equals(lb.getStatus())     ? "selected" : "" %>>Tarde</option>
                            <option value="OUTDATED" <%= "OUTDATED".equals(lb.getStatus()) ? "selected" : "" %>>Desfasado</option>
                        </select>
                        <button type="submit" class="btn btn-sm btn-warning">Guardar</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <% } %>
    <% } %>

    <%-- Préstamos de materiales --%>
    <% if("ANALOGIC".equals(role)){ %>
    <h4>Préstamos de Materiales</h4>
    <% if (loanMaterials.isEmpty()) { %>
        <p class="text-muted">No hay préstamos de materiales para esta boleta.</p>
    <% } else { %>
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>#</th><th>Material</th><th>Fecha Préstamo</th>
                <th>Fecha Devolución</th><th>Estatus Actual</th><th>Cambiar Estatus</th>
            </tr>
        </thead>
        <tbody>
            <% for (LoanMaterial lm : loanMaterials) { %>
            <tr>
                <td><%= lm.getIdLoanMaterial() %></td>
                <td><%= lm.getIdLabMaterial().getMaterialName() %></td>
                <td><%= lm.getLoanDate() %></td>
                <td><%= lm.getReturnDate() %></td>
                <td><%= lm.getStatus() %></td>
                <td>
                    <form action="SvUpdateLoan" method="POST" class="d-flex gap-2">
                        <input type="hidden" name="tipo"   value="material">
                        <input type="hidden" name="id"     value="<%= lm.getIdLoanMaterial() %>">
                        <input type="hidden" name="boleta" value="<%= boleta %>">
                        <select name="status" class="form-select form-select-sm">
                            <option value="Activo"    <%= "Activo".equals(lm.getStatus())    ? "selected" : "" %>>Activo</option>
                            <option value="Tarde"     <%= "Tarde".equals(lm.getStatus())     ? "selected" : "" %>>Tarde</option>
                            <option value="Desfasado" <%= "Desfasado".equals(lm.getStatus()) ? "selected" : "" %>>Desfasado</option>
                        </select>
                        <button type="submit" class="btn btn-sm btn-warning">Guardar</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <% } %>
<% } %>
    <% } %>
</body>
</html>