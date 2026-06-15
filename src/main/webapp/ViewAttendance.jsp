<%-- 
    Document   : ViewAttendance
    Created on : 8 jun 2026, 7:46:05 p.m.
    Author     : XPxTBxLLX
--%>

<%@page import="com.equipo1.entities.Users"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    Users user = (Users) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (user == null || role == null || !role.equals("STUDENT")) {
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
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    <title>Mis Asistencias</title>
</head>
<body>

    <div class="escom-header">
        <h1>ACCESCOM</h1>
        <p>Escuela Superior de Cómputo - IPN</p>
    </div>

    <div class="admin-header">
        <h1>Mis Asistencias</h1>
    </div>

    <c:if test="${not empty error}">
        <p style="color:red;">${error}</p>
    </c:if>

    <c:choose>
        <c:when test="${empty attendances}">
            <p>No hay asistencias registradas.</p>
        </c:when>
        <c:otherwise>
            <table class="table table-striped table-hover custom-table">
                <tr>
                    <th>Fecha</th>
                    <th>Materia</th>
                    <th>Grupo</th>
                    <th>Status</th>
                </tr>
                <c:forEach var="att" items="${attendances}">
                    <tr>
                        <td><fmt:formatDate value="${att.checkDate}"
                                pattern="dd/MM/yyyy HH:mm"/></td>
                        <td>${att.idEnrollment.idSchedule.idSubject.name}</td>
                        <td>${att.idEnrollment.idSchedule.idGroup.aGroup}</td>
                        <td>${att.status}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>

    <div class="text-center mt-4">
        <a href="Student.jsp" class="btn btn-secondary">
            Volver
        </a>
    </div>

    <div class="escom-footer">
        <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
    </div>

</body>
</html>
