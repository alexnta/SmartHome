package com.smarthome.controller.authientication;

import com.smarthome.dao.UserDAO;
import com.smarthome.dto.UserDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        try {
            String user = request.getParameter("txtUsername");
            String pass = request.getParameter("txtPassword");

            UserDAO dao = new UserDAO();
            UserDTO loginUser = dao.checkLogin(user, pass);

            if (loginUser != null) {
                HttpSession session = request.getSession();
                
                session.setAttribute("LOGIN_USER", loginUser);
                
                response.sendRedirect("MainController?action=Dashboard");
                
            } else {
                request.setAttribute("ERROR", "Tài khoản, mật khẩu không đúng hoặc đã bị khóa!");
                
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("ERROR", "Lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}