package com.equipo1.servlets;

import com.equipo1.dto.CredentialData;
import com.equipo1.entities.Professor;
import com.equipo1.entities.Student;
import com.equipo1.entities.Users;
import com.equipo1.logic.Controller;
import java.io.IOException;
import java.sql.Date; // Importante para la fecha
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "SvRegisterUser", urlPatterns = {"/SvRegisterUser"})
public class SvRegisterUser extends HttpServlet {

    Controller controller = new Controller();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            // Extraer los 7 datos del formulario
            String fullname = request.getParameter("fullname");
            String birthdateStr = request.getParameter("birthdate");
            String email = request.getParameter("email");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String role = request.getParameter("role");
            
            // Convertir el texto de la fecha (YYYY-MM-DD) a java.sql.Date
            Date birthdate = Date.valueOf(birthdateStr);
            
            if(fullname == null){
                throw new Exception ("El nombre es obligatorio");
            }
            if(username == null){
                throw new Exception ("El usuario es obligatorio");
            }
            if(password == null){
                throw new Exception ("El password es obligatorio");
            }
            if(role == null){
                throw new Exception ("El rol es obligatorio");
            }
            
            String boleta = null;
            String carrer = null;
            String boletaPr= null;
            
            switch(role){
                case "STUDENT":
                    boleta = request.getParameter("boleta");
                    carrer = request.getParameter("carrer");
                    if(boleta == null || boleta.trim().isEmpty()){
                        throw new Exception("La boleta es obligatoria");
                    }
                    if(carrer == null || carrer.trim().isEmpty()){
                        throw new Exception("La boleta es obligatoria");
                    }
                    break;
                case "PROFESSOR":
                    boletaPr = request.getParameter("boleta_pr");
                    if(boleta == null || boleta.trim().isEmpty()){
                        throw new Exception("El numero de empleado es obligatoria");
                    }
                    break;
            }
            
            Users user = controller.createUser(fullname, birthdate, email, username, password, role);
            
            switch(role){
                case "STUDENT":
                    if (boleta == null || boleta.trim().isEmpty()) {
                        throw new Exception("La boleta es obligatoria para estudiantes.");
                    }
                    Student student = new Student();
                    student.setBoletaSt(boleta.trim());
                    student.setCarrer(carrer);
                    student.setStatus("ACTIVE");
                    student.setIdStudent(user.getIdUser());
                    student.setUsers(user);
                    controller.createStudent(student);
                    break;
                case "PROFESSOR":
                    Professor professor = new Professor();
                    professor.setIdProfessor(user.getIdUser());
                    professor.setBoletaPr(boletaPr.trim());
                    professor.setUsers(user);
                    controller.createProfessor(professor);
                    break;                                
            }               
            // Redirigir de vuelta al panel con mensaje de éxito
            System.out.println("[SvRegisterUser] OK | Nombre=" + fullname + " role=" + role + " nombre de usuario = " + username);

            request.setAttribute("mensaje", "Usuario registrado correctamente");
            request.setAttribute("tipoMensaje", "success");
            request.getRequestDispatcher("RegisterUser.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.out.println("[SvRegisterUser] ERROR | " + e.getMessage());
            e.printStackTrace();
           request.setAttribute("mensaje", "Error al registrar usuario");
            request.setAttribute("tipoMensaje", "error");
            request.getRequestDispatcher("RegisterUser.jsp").forward(request, response);
        }
    }
}