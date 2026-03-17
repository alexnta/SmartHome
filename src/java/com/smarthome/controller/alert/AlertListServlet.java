package com.smarthome.controller.alert;

import com.smarthome.dao.AlertDAO;
import com.smarthome.dto.AlertDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "AlertListServlet", urlPatterns = {"/AlertListServlet"})
public class AlertListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("LOGIN_USER") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            com.smarthome.dto.UserDTO loginUser = (com.smarthome.dto.UserDTO) session.getAttribute("LOGIN_USER");

            int userId = loginUser.getUserId();
            String roleName = loginUser.getRoleName();

            AlertDAO dao = new AlertDAO();
            List<AlertDTO> alertList = dao.getAllAlerts(userId, roleName);

            request.setAttribute("ALERT_LIST", alertList);
            request.getRequestDispatcher("alert-list.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("Lỗi tải danh sách cảnh báo: " + e.getMessage());
        }
    }
}
