package com.smarthome.controller.alert;

import com.smarthome.dao.AlertDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "UpdateAlertStatusServlet", urlPatterns = {"/UpdateAlertStatusServlet"})
public class UpdateAlertStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int alertId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            AlertDAO dao = new AlertDAO();
            dao.updateAlertStatus(alertId, status);
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=AlertList");
        }
    }
}