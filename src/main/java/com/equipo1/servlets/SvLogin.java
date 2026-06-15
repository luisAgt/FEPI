/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.equipo1.servlets;

import com.equipo1.entities.Professor;
import com.equipo1.entities.Student;
import com.equipo1.entities.Users;
import com.equipo1.logic.Controller;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author XPxTBxLLX
 */
@WebServlet(name = "SvLogin", urlPatterns = {"/SvLogin"})
public class SvLogin extends HttpServlet {

    Controller controller = new Controller();
    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
        HttpSession session = request.getSession(false);
        
        if(session != null){
            session.invalidate();
        }
        
        response.sendRedirect("Login.jsp");
        
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
        
        try{
        String uname = request.getParameter("username");
        String pass = request.getParameter("password");
        
        Users user = controller.ValidateUser(uname, pass);
                
        if(user == null){
             request.setAttribute("mensaje", "Credenciales incorrectas");
            request.setAttribute("tipoMensaje", "error");
            response.sendRedirect("Login.jsp?error=Credentials");
            request.getParameter("error");
            return;
        }
        
        String role = user.getRole();
        HttpSession session = request.getSession();
        
        session.setAttribute("user", user);
        session.setAttribute("role", role);
        session.setAttribute("id_user", user.getIdUser());
        session.setAttribute("username", user.getUsername());

        switch (role) {
                case "ADMIN":
                    response.sendRedirect("Admin.jsp");
                    break;
                case "STUDENT":
                    Student student = controller.findStudentByBoleta(user.getUsername());
                    if(student != null){
                        session.setAttribute("student", student);
                    }
                    response.sendRedirect("Student.jsp");
                    break;
                case "PROFESSOR":
                    Professor professor = controller.findProfessorById(user.getIdUser());
                    if(professor != null){
                        session.setAttribute("professor", professor);
                    }
                    response.sendRedirect("Professor.jsp");
                    break;
                case "EXECUTIVE":
                    response.sendRedirect("SvExecutive");
                    break;
                case "LIBRARIAN":
                    response.sendRedirect("Library.jsp");
                    break;
                case "ANALOGIC":
                    response.sendRedirect("Laboratory.jsp");
                    break;
                default:
                    response.sendRedirect("Login.jsp?error=role");
                    break;
            }
        
        System.out.println("[SvLogin] OK | usuario=" + user.getFullname() + " correo= " + user.getEmail());

        }catch(Exception e){
            System.out.println("[SvLogin] ERROR | " + "Error al iniciar sesion");
            e.printStackTrace();
           request.setAttribute("mensaje", e.getMessage());
            request.setAttribute("tipoMensaje", "error");
            request.getRequestDispatcher("Login.jsp").forward(request, response);
        }
        
        
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
