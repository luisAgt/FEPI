package com.equipo1.servlets;

import com.equipo1.logic.Controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "SvRegisterBook", urlPatterns = {"/SvRegisterBook"})
public class SvRegisterBook extends HttpServlet {

    Controller controller = new Controller();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            // Extraer datos
            String tittle = request.getParameter("tittle");
            String editorial = request.getParameter("editorial");
            int edition = Integer.parseInt(request.getParameter("edition"));
            String author = request.getParameter("author");
            int stock = Integer.parseInt(request.getParameter("stock"));
            String status = request.getParameter("status");
            
            // Enviar al Controller
            controller.createBook(tittle, editorial, edition, author, stock, status);
            System.out.println("[SvRegisterBook] OK | titulo=" + tittle + " stock=" + stock + " status= " + status);

            request.setAttribute("mensaje", "Libro registrado correctamente");
            request.setAttribute("tipoMensaje", "success");
            request.getRequestDispatcher("RegisterBook.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.out.println("[SvRegisterBook] ERROR | " + e.getMessage());
            e.printStackTrace();
           request.setAttribute("mensaje", "Error al registrar libro");
            request.setAttribute("tipoMensaje", "error");
            request.getRequestDispatcher("RegisterBook.jsp").forward(request, response);
        }
    }
}