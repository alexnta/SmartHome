package com.smarthome.controller;

import com.smarthome.dao.HomeDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ToggleHomeServlet", urlPatterns = {"/ToggleHomeServlet"})
public class ToggleHomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int homeId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            HomeDAO dao = new HomeDAO();
            dao.toggleHomeStatus(homeId, status);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=HomeList");
        }
    }
}