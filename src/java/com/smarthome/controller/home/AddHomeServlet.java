package com.smarthome.controller;

import com.smarthome.dao.HomeDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "AddHomeServlet", urlPatterns = {"/AddHomeServlet"})
public class AddHomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("add-home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            String code = request.getParameter("txtCode");
            String name = request.getParameter("txtName");
            String address = request.getParameter("txtAddress");
            
            HomeDAO dao = new HomeDAO();
            dao.addHome(code, name, address);
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=HomeList");
        }
    }
}