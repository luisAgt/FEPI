<%-- 
    Document   : SubjectsP
    Created on : 10 jun 2026, 3:00:01 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
<!DOCTYPE html>
<html>
<head>
    <title>Mis Materias</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="container mt-4">

        <div class="admin-header">
            <h1>Mis Materias Asignadas</h1>
            <h3>Consulta de horario académico</h3>
        </div>

        <% String mensaje = (String) request.getAttribute("mensaje");
           String tipoMensaje = (String) request.getAttribute("tipoMensaje");

           if (mensaje != null) { %>

            <div class="alert <%= "success".equals(tipoMensaje)
                    ? "alert-success"
                    : "alert-danger" %>">
                <%= mensaje %>
            </div>

        <% } %>

        <c:choose>

            <c:when test="${empty schedules}">

                <div class="alert alert-info">
                    No tienes materias asignadas.
                </div>

            </c:when>

            <c:otherwise>

                <div class="custom-table">

                    <table class="table table-hover mb-0">

                        <thead>
                            <tr>
                                <th>Código</th>
                                <th>Materia</th>
                                <th>Grupo</th>
                                <th>Carrera</th>
                                <th>Semestre</th>
                                <th>Día</th>
                                <th>Inicio</th>
                                <th>Fin</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="sc" items="${schedules}">

                                <tr>
                                    <td>${sc.idSubject.code}</td>
                                    <td>${sc.idSubject.name}</td>
                                    <td>${sc.idGroup.AGroup}</td>
                                    <td>${sc.idGroup.carrer}</td>
                                    <td>${sc.idGroup.semester}</td>
                                    <td>${sc.idHorary.weekDay}</td>
                                    <td>${sc.idHorary.startTime}</td>
                                    <td>${sc.idHorary.endTime}</td>
                                </tr>

                            </c:forEach>

                        </tbody>

                    </table>

                </div>

            </c:otherwise>

        </c:choose>

        <div class="text-center mt-4">

            <a href="Professor.jsp" class="btn btn-secondary">
                Regresar
            </a>

        </div>

    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>
