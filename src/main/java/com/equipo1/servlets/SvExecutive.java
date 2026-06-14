/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.equipo1.servlets;

import com.equipo1.logic.Controller;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author XPxTBxLLX
 */
@WebServlet(name = "SvExecutive", urlPatterns = {"/SvExecutive"})
public class SvExecutive extends HttpServlet {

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
        try{
            request.setAttribute("totalStudents",   controller.countUsersByRole("STUDENT"));
            request.setAttribute("totalProfessors", controller.countUsersByRole("PROFESSOR"));
            request.setAttribute("totalAnalogic",   controller.countUsersByRole("ANALOGIC"));
            request.setAttribute("totalLibrarians", controller.countUsersByRole("LIBRARIAN"));

            // Asistencias
            request.setAttribute("attendanceToday",     controller.countAttendanceToday());
            request.setAttribute("attendanceThisMonth", controller.countAttendanceThisMonth());
            request.setAttribute("attendanceThisYear",  controller.countAttendanceThisYear());

            // Préstamos activos
            request.setAttribute("activeLoanBooks",     controller.countActiveLoanBooks());
            request.setAttribute("activeLoanMaterials", controller.countActiveLoanMaterials());

            // Más solicitados (top 5)
            request.setAttribute("topBooks",     controller.findMostRequestedBooks(5));
            request.setAttribute("topMaterials", controller.findMostRequestedMaterials(5));

            // Accesos
            request.setAttribute("accessToday", controller.countAccessToday());
            LocalDate today = LocalDate.now();
            request.setAttribute("accessByDate", controller.countAccessByDate(
                today.withDayOfMonth(1), today));

            request.getRequestDispatcher("Executive.jsp").forward(request, response);
        }catch(Exception e){
            System.out.println("[SvExecutive] Error: " + e.getMessage());
            request.setAttribute("mensaje", "Error al cargar el dashboard");
            request.setAttribute("tipoMensaje", "danger");
            request.getRequestDispatcher("Executive.jsp").forward(request, response);
        }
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
        processRequest(request, response);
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
