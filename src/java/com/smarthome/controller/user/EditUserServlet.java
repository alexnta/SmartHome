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

@WebServlet(name = "EditUserServlet", urlPatterns = {"/EditUserServlet"})
public class EditUserServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int userId = Integer.parseInt(request.getParameter("id"));
            UserDAO dao = new UserDAO();
            
            UserDTO user = dao.getUserById(userId);
            List<RoleDTO> roleList = dao.getAllRoles();
            
            request.setAttribute("USER_INFO", user);
            request.setAttribute("ROLE_LIST", roleList);
            
            request.getRequestDispatcher("edit-user.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        int userId = Integer.parseInt(request.getParameter("txtUserId"));
        String fullName = request.getParameter("txtFullName");
        String email = request.getParameter("txtEmail");
        int roleId = Integer.parseInt(request.getParameter("ddlRole"));

        try {
            UserDAO dao = new UserDAO();
            dao.updateUser(userId, fullName, email, roleId);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=UserList");
        }
    }
}