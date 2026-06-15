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
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="container mt-4">

        <div class="admin-header">
            <h1>Actualizar Estatus de Préstamo</h1>
            <h3>Gestión de préstamos activos</h3>
        </div>

        <!-- Buscador -->
        <div class="upload-card mb-4">

            <h4>Buscar Estudiante</h4>

            <form action="SvUpdateLoan" method="GET" class="d-flex gap-2">

                <input
                    type="text"
                    name="boleta"
                    class="form-control"
                    placeholder="Boleta del estudiante"
                    value="<%= boleta != null ? boleta : "" %>"
                    required>

                <button
                    type="submit"
                    class="btn btn-primary">
                    Buscar
                </button>

            </form>

        </div>

        <% String msg = (String) request.getAttribute("mensaje");
           if (msg != null) { %>

        <div class="alert alert-<%= request.getAttribute("tipoMensaje") %>">
            <%= msg %>
        </div>

        <% } %>

        <% if (loanBooks != null) { %>

        <!-- PRESTAMOS LIBROS -->
        <% if("LIBRARIAN".equals(role)){ %>

        <div class="admin-header">
            <h3>Préstamos de Libros</h3>
        </div>

        <% if (loanBooks.isEmpty()) { %>

            <div class="alert alert-info">
                No hay préstamos de libros para esta boleta.
            </div>

        <% } else { %>

        <div class="custom-table mb-4">

            <table class="table table-hover mb-0">

                <thead>
                    <tr>
                        <th>#</th>
                        <th>Libro</th>
                        <th>Fecha Préstamo</th>
                        <th>Fecha Devolución</th>
                        <th>Estatus Actual</th>
                        <th>Cambiar Estatus</th>
                    </tr>
                </thead>

                <tbody>

                    <% for (LoanBook lb : loanBooks) { %>

                    <tr>

                        <td><%= lb.getIdLoanBook() %></td>
                        <td><%= lb.getIdBook().getTittle() %></td>
                        <td><%= lb.getLoanDate() %></td>
                        <td><%= lb.getReturnDate() %></td>

                        <td>

                            <%
                            String status = lb.getStatus();

                            if("ACTIVE".equals(status)){
                            %>

                                <span class="badge bg-success">Activo</span>

                            <%
                            }else if("LATE".equals(status)){
                            %>

                                <span class="badge bg-warning text-dark">Tarde</span>

                            <%
                            }else{
                            %>

                                <span class="badge bg-danger">Desfasado</span>

                            <%
                            }
                            %>

                        </td>

                        <td>

                            <form action="SvUpdateLoan" method="POST" class="d-flex gap-2">

                                <input type="hidden" name="tipo" value="book">

                                <input
                                    type="hidden"
                                    name="id"
                                    value="<%= lb.getIdLoanBook() %>">

                                <input
                                    type="hidden"
                                    name="boleta"
                                    value="<%= boleta %>">

                                <select
                                    name="status"
                                    class="form-select form-select-sm">

                                    <option value="ACTIVE"
                                        <%= "ACTIVE".equals(lb.getStatus()) ? "selected" : "" %>>
                                        Activo
                                    </option>

                                    <option value="LATE"
                                        <%= "LATE".equals(lb.getStatus()) ? "selected" : "" %>>
                                        Tarde
                                    </option>

                                    <option value="OUTDATED"
                                        <%= "OUTDATED".equals(lb.getStatus()) ? "selected" : "" %>>
                                        Desfasado
                                    </option>

                                </select>

                                <button
                                    type="submit"
                                    class="btn btn-warning btn-sm">
                                    Guardar
                                </button>

                            </form>

                        </td>

                    </tr>

                    <% } %>

                </tbody>

            </table>

        </div>

        <% } %>
        <% } %>

        <!-- PRESTAMOS MATERIALES -->
        <% if("ANALOGIC".equals(role)){ %>

        <div class="admin-header">
            <h3>Préstamos de Materiales</h3>
        </div>

        <% if (loanMaterials.isEmpty()) { %>

            <div class="alert alert-info">
                No hay préstamos de materiales para esta boleta.
            </div>

        <% } else { %>

        <div class="custom-table mb-4">

            <table class="table table-hover mb-0">

                <thead>
                    <tr>
                        <th>#</th>
                        <th>Material</th>
                        <th>Fecha Préstamo</th>
                        <th>Fecha Devolución</th>
                        <th>Estatus Actual</th>
                        <th>Cambiar Estatus</th>
                    </tr>
                </thead>

                <tbody>

                    <% for (LoanMaterial lm : loanMaterials) { %>

                    <tr>

                        <td><%= lm.getIdLoanMaterial() %></td>
                        <td><%= lm.getIdLabMaterial().getMaterialName() %></td>
                        <td><%= lm.getLoanDate() %></td>
                        <td><%= lm.getReturnDate() %></td>

                        <td>

                            <%
                            String statusMat = lm.getStatus();

                            if("Activo".equals(statusMat)){
                            %>

                                <span class="badge bg-success">Activo</span>

                            <%
                            }else if("Tarde".equals(statusMat)){
                            %>

                                <span class="badge bg-warning text-dark">Tarde</span>

                            <%
                            }else{
                            %>

                                <span class="badge bg-danger">Desfasado</span>

                            <%
                            }
                            %>

                        </td>

                        <td>

                            <form action="SvUpdateLoan" method="POST" class="d-flex gap-2">

                                <input type="hidden" name="tipo" value="material">

                                <input
                                    type="hidden"
                                    name="id"
                                    value="<%= lm.getIdLoanMaterial() %>">

                                <input
                                    type="hidden"
                                    name="boleta"
                                    value="<%= boleta %>">

                                <select
                                    name="status"
                                    class="form-select form-select-sm">

                                    <option value="Activo"
                                        <%= "Activo".equals(lm.getStatus()) ? "selected" : "" %>>
                                        Activo
                                    </option>

                                    <option value="Tarde"
                                        <%= "Tarde".equals(lm.getStatus()) ? "selected" : "" %>>
                                        Tarde
                                    </option>

                                    <option value="Desfasado"
                                        <%= "Desfasado".equals(lm.getStatus()) ? "selected" : "" %>>
                                        Desfasado
                                    </option>

                                </select>

                                <button
                                    type="submit"
                                    class="btn btn-warning btn-sm">
                                    Guardar
                                </button>

                            </form>

                        </td>

                    </tr>

                    <% } %>

                </tbody>

            </table>

        </div>

        <% } %>
        <% } %>

        <% } %>

        <div class="text-center mt-4">

            <% if("LIBRARIAN".equals(role)){ %>

                <a href="Librarian.jsp" class="btn btn-secondary">
                    Regresar
                </a>

            <% } else { %>

                <a href="Analogic.jsp" class="btn btn-secondary">
                    Regresar
                </a>

            <% } %>

        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>