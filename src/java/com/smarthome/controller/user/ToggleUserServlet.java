package com.smarthome.controller.user;

import com.smarthome.dao.UserDAO;
import com.smarthome.dto.UserDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ToggleUserServlet", urlPatterns = {"/ToggleUserServlet"})
public class ToggleUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("LOGIN_USER") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        UserDTO loginUser = (UserDTO) session.getAttribute("LOGIN_USER");
        if (!"Admin".equals(loginUser.getRoleName())) {
            response.sendRedirect("DashboardServlet");
            return;
        }

        try {
            String idStr = request.getParameter("id");
            String statusStr = request.getParameter("status");

            if (idStr != null && statusStr != null) {
                int targetUserId = Integer.parseInt(idStr);
                int currentStatus = Integer.parseInt(statusStr);

                if (targetUserId != loginUser.getUserId()) {
                    UserDAO dao = new UserDAO();
                    dao.toggleUserStatus(targetUserId, currentStatus);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=UserList");
        }
    }
}
