<%-- 
    Document   : Subjects
    Created on : 5 jun 2026, 2:55:24 a.m.
    Author     : XPxTBxLLX
--%>
<%@page import="com.equipo1.entities.Users"%>
<%@page import="com.equipo1.entities.Student"%>
<%@page import = "com.equipo1.entities.Enrollment" %>
<%@page import = "java.util.List" %>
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
    
    List<Enrollment> enrolls = (List<Enrollment>) request.getAttribute("enrollments");
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="css/style.css">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <div class="escom-header">
    <h1>ACCESCOM</h1>
    <p>Escuela Superior de Cómputo - IPN</p>
</div>
        <div class="container mt-4">
        <div class="admin-header">
            <h1>Materias Inscritas</h1>
        </div>
        <%
            if(enrolls == null || enrolls.isEmpty()){
            
        %>
        <div class="upload-card">

            <h2>Subir Comprobante de Horario</h2>

            <form action="SvUploadSchedule" method="POST" enctype="multipart/form-data">

                <input
                    type="file"
                    name="schedulePDF"
                    accept=".pdf"
                    class="form-control mb-3">

                <button type="submit" class="btn btn-primary">
                    Subir PDF
                </button>

            </form>

        </div>
        
        <%
            } else{
        %>      
        
        <h2>Materias inscritas</h2>
        <table class="table table-striped table-hover custom-table">
            <tr>
                <th>Materia</th>
                <th>Grupo</th>
                <th>Dia</th>
                <th>Horario</th>
                <th>Creditos</th>
                <th>Docente</th>
            </tr>
            
            <%
                for(Enrollment e : enrolls){                                 
            %>
            <tr>
                <td>
                    <%=
                        e.getIdSchedule().getIdSubject().getName()
                    %>
                </td>
                <td>
                    <%=
                        e.getIdSchedule().getIdGroup().getAGroup()
                    %>
                </td>
                <td>
                    <%=
                        e.getIdSchedule().getIdHorary().getWeekDay()
                    %>
                </td>
                <td>
                    <%=
                        e.getIdSchedule().getIdHorary().getStartTime()
                    %>
                    -
                    <%=
                        e.getIdSchedule().getIdHorary().getEndTime()
                    %>
                </td>
                
            </tr>
            <%
                }
            %>
        </table>
        <%
            }
        %>
        </div>

        <div class="text-center mb-4">
            <a href="Student.jsp" class="btn btn-secondary">
                Regresar
            </a>
        </div>

        <div class="escom-footer">
            <p>ACCESCOM © 2026 - Instituto Politécnico Nacional</p>
        </div>

    </body>
</html>