package com.equipo1.servlets;

import com.equipo1.logic.Controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "SvRegisterMaterial", urlPatterns = {"/SvRegisterMaterial"})
public class SvRegisterMaterial extends HttpServlet {

    Controller controller = new Controller();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            String name = request.getParameter("name");
            int stock = Integer.parseInt(request.getParameter("stock"));
            //FIXME: implementar status y descripcion en RegisterMaterial.jsp
            String status = request.getParameter("status");
            String description = request.getParameter("description");
            
            controller.createMaterial(name, stock, description, status);
            
            System.out.println("[SvRegisterMaterial] OK | nombre=" + name + " status=" + status);

            request.setAttribute("mensaje", "Material registrado correctamente");
            request.setAttribute("tipoMensaje", "success");
            request.getRequestDispatcher("Attendance.jsp").forward(request, response);
            
            response.sendRedirect("Admin.jsp?status=success");
            
        } catch (Exception e) {
            System.out.println("[SvRegisterMaterial] ERROR | " + e.getMessage());
            e.printStackTrace();
           request.setAttribute("mensaje", "Error al registrar material");
            request.setAttribute("tipoMensaje", "error");
            request.getRequestDispatcher("RegisterMaterial.jsp").forward(request, response);
        }
    }
}