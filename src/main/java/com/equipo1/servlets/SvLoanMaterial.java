/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.equipo1.servlets;

import com.equipo1.logic.Controller;
import com.equipo1.entities.LabMaterial;
import com.equipo1.entities.Student;
import java.time.LocalDate;
import java.time.LocalDateTime;// <-- FALTA ESTA
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


/**
 *
 * @author XPxTBxLLX
 */
@WebServlet(name = "SvLoanMaterial", urlPatterns = {"/SvLoanMaterial"})
public class SvLoanMaterial extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    Controller controller = new Controller();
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
        
        
        
        List<LabMaterial> materials = controller.getAvailableMaterials();
        System.out.println("Materiales: " + materials.size());
        request.setAttribute("materials", materials);        
        request.getRequestDispatcher("/LoanMaterial.jsp").forward(request, response);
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
        
        try {
            // 1. Recibir boleta y buscar estudiante
            String boleta = request.getParameter("boleta");
            Student student = controller.findStudentByBoleta(boleta);
            if (student == null) {
                throw new Exception("No existe alumno con boleta: " + boleta);
            }
            int idUser = student.getUsers().getIdUser();

            int idMaterial = Integer.parseInt(request.getParameter("id_lab_material"));
            String status = request.getParameter("status");

            // 2. Fechas
            LocalDateTime loanDate = LocalDateTime.now();
            String returnDateStr = request.getParameter("return_date");
            LocalDate returnDate = LocalDate.parse(returnDateStr);
            java.time.DayOfWeek day = loanDate.getDayOfWeek();
            
            if(day ==   java.time.DayOfWeek.SATURDAY || day ==  java.time.DayOfWeek.SUNDAY){
                 request.setAttribute("mensaje", "Solo se permiten prestamos de lunes a viernes");
            request.setAttribute("tipoMensaje", "error");
                throw new Exception("Solo se permiten prestamos de lunes a vienes");
            }

            int hour = LocalDateTime.now().getHour();
            if(hour < 8 || hour >= 19 ){
                 request.setAttribute("mensaje", "Solo se permiten prestamos de  8:00 - 19:00");
            request.setAttribute("tipoMensaje", "error");
                throw new Exception ("Solo se permiten prestamos de 8:00 - 19:00");
            }
            // 3. Registrar préstamo
            controller.createLoanMaterial(idMaterial, idUser, loanDate, returnDate, status);

            System.out.println("[SvLoanMaterial] OK | boleta=" + boleta 
                + " idMaterial=" + idMaterial + " status=" + status);

            request.setAttribute("mensaje", "Préstamo registrado correctamente");
            request.setAttribute("tipoMensaje", "success");
            request.getRequestDispatcher("LoanMaterial.jsp").forward(request, response);
            
        } catch (Exception e) {
            // Si tu Controller lanza error (ej. "Stock insuficiente" o "Usuario no encontrado")
             System.out.println("[SvLoanMaterial] ERROR | " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("mensaje", "Error al registrar prestamo");
            request.setAttribute("tipoMensaje", "error");
            request.getRequestDispatcher("LoanMaterial.jsp").forward(request, response);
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
