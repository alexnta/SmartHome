package com.smarthome.controller;

import com.smarthome.dao.HomeDAO;
import com.smarthome.dto.HomeDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EditHomeServlet", urlPatterns = {"/EditHomeServlet"})
public class EditHomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int homeId = Integer.parseInt(request.getParameter("id"));
            HomeDAO dao = new HomeDAO();
            HomeDTO home = dao.getHomeById(homeId);
            
            request.setAttribute("HOME_INFO", home);
            request.getRequestDispatcher("edit-home.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            int homeId = Integer.parseInt(request.getParameter("txtHomeId"));
            String code = request.getParameter("txtCode");
            String name = request.getParameter("txtName");
            String address = request.getParameter("txtAddress");

            HomeDAO dao = new HomeDAO();
            dao.updateHome(homeId, code, name, address);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=HomeList");
        }
    }
}