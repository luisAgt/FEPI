/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.equipo1.servlets;

import com.equipo1.entities.Book;
import com.equipo1.entities.Student;
import com.equipo1.logic.Controller;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.LocalDateTime;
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
@WebServlet(name = "SvLoanBook", urlPatterns = {"/SvLoanBook"})
public class SvLoanBook extends HttpServlet {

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
       
        
        List<Book> books = controller.getAvailableBooks();
        System.out.println("Libros: " + books.size());
        request.setAttribute("books", books);
        
        request.getRequestDispatcher("/LoanBook.jsp").forward(request, response);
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
            // 1. Recibir datos del JSP
            String boleta = request.getParameter("boleta");
            Student student = controller.findStudentByBoleta(boleta);
            if(student == null){
                throw new Exception ("No existe alumno con boleta:" + boleta);
            }
            int idUser = student.getUsers().getIdUser();
            
            int idBook = Integer.parseInt(request.getParameter("id_book"));
            String status = request.getParameter("status");
            
            // 2. Convertir la fecha que viene del input type="date"
            String returnDateStr = request.getParameter("return_date");
            LocalDate returnDate = LocalDate.parse(returnDateStr); // Convierte "2026-06-15" a objeto Date
            
            // Fecha actual de préstamo
            LocalDateTime loanDate = LocalDateTime.now();
            
             java.time.DayOfWeek day = loanDate.getDayOfWeek();
            
            if(day ==   java.time.DayOfWeek.SATURDAY || day ==  java.time.DayOfWeek.SUNDAY){
                 request.setAttribute("mensaje", "Solo se permiten prestamos de  8:00 - 19:00");
            request.setAttribute("tipoMensaje", "error");
                throw new Exception("Solo se permiten prestamos de lunes a vienes");
            }

            int hour = LocalDateTime.now().getHour();
            if(hour < 8 || hour >= 19 ){
                request.setAttribute("mensaje", "Solo se permiten prestamos de  8:00 - 19:00");
            request.setAttribute("tipoMensaje", "error");
                throw new Exception ("Solo se permiten prestamos de 8:00 - 19:00");
            }
            // 3. Llamar al controlador con los datos reales
            
            request.setAttribute("fullname", student.getUsers().getFullname());
            request.setAttribute("return_date", returnDate);
            request.setAttribute("email", student.getUsers().getEmail());
            controller.createLoanBook(idBook, idUser, loanDate, returnDate, status);
            
            System.out.println("[SvLoanBook] OK - Préstamo registrado | boleta=" + boleta + " idBook=" + idBook + " status=" + status);
            
            request.setAttribute("mensaje", "Préstamo registrado correctamente");
            request.setAttribute("tipoMensaje", "success");
            request.getRequestDispatcher("LoanBook.jsp").forward(request, response);            
        } catch (Exception e) {
             System.out.println("[SvLoanBook] ERROR | " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("mensaje", "Error al registrar prestamo");
            request.setAttribute("tipoMensaje", "error");
            request.getRequestDispatcher("LoanBook.jsp").forward(request, response);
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
