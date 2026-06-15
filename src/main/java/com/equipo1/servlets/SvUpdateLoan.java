/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.equipo1.servlets;

import com.equipo1.entities.LoanBook;
import com.equipo1.entities.LoanMaterial;
import com.equipo1.logic.Controller;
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
@WebServlet(name = "SvUpdateLoan", urlPatterns = {"/SvUpdateLoan"})
public class SvUpdateLoan extends HttpServlet {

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

    Controller controller = new Controller();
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
        String boleta = request.getParameter("boleta");
        String role   = (String) request.getSession().getAttribute("role");

        if (boleta != null && !boleta.trim().isEmpty()) {
            if ("LIBRARIAN".equals(role)) {
                request.setAttribute("loanBooks", controller.findLoanBooksByBoleta(boleta.trim()));
            } else if ("ANALOGIC".equals(role)) {
                request.setAttribute("loanMaterials", controller.findLoanMaterialsByBoleta(boleta.trim()));
            }
            request.setAttribute("boleta", boleta.trim());
        }
        request.getRequestDispatcher("UpdateLoan.jsp").forward(request, response);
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
            String tipo   = request.getParameter("tipo");   // "book" o "material"
            int id        = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");
            String boleta = request.getParameter("boleta");

            if ("book".equals(tipo)) {
                controller.updateLoanBookStatus(id, status);
            } else {
                controller.updateLoanMaterialStatus(id, status);
            }

            response.sendRedirect("SvUpdateLoan?boleta=" + boleta);
        } catch (Exception e) {
            request.setAttribute("mensaje", "Error: " + e.getMessage());
            request.setAttribute("tipoMensaje", "danger");
            request.getRequestDispatcher("UpdateLoan.jsp").forward(request, response);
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
