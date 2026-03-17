package com.smarthome.controller.user;

import com.smarthome.dao.UserDAO;
import com.smarthome.dto.RoleDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "AddUserServlet", urlPatterns = {"/AddUserServlet"})
public class AddUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            UserDAO dao = new UserDAO();
            List<RoleDTO> roleList = dao.getAllRoles();
            request.setAttribute("ROLE_LIST", roleList);
            request.getRequestDispatcher("add-user.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        String user = request.getParameter("txtUsername");
        String pass = request.getParameter("txtPassword");
        String fullName = request.getParameter("txtFullName");
        String email = request.getParameter("txtEmail");
        int roleId = Integer.parseInt(request.getParameter("ddlRole"));

        try {
            UserDAO dao = new UserDAO();
            dao.addUser(user, pass, fullName, email, roleId);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=UserList");
        }
    }
}