package com.smarthome.controller.user;

import com.smarthome.dao.UserDAO;
import com.smarthome.dto.RoleDTO;
import com.smarthome.dto.UserDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "UserListServlet", urlPatterns = {"/UserListServlet"})
public class UserListServlet extends HttpServlet {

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
            UserDAO dao = new UserDAO();
            List<UserDTO> userList = dao.getAllUsers();
            List<RoleDTO> roleList = dao.getAllRoles(); 

            request.setAttribute("USER_LIST", userList);
            request.setAttribute("ROLE_LIST", roleList);

            request.getRequestDispatcher("user-list.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
