package com.smarthome.controller.home;

import com.smarthome.dao.HomeDAO;
import com.smarthome.dto.HomeDTO;
import com.smarthome.dto.UserDTO; 
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "HomeListServlet", urlPatterns = {"/HomeListServlet"})
public class HomeListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("LOGIN_USER") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            UserDTO loginUser = (UserDTO) session.getAttribute("LOGIN_USER");
            int userId = loginUser.getUserId();
            String roleName = loginUser.getRoleName();

            HomeDAO dao = new HomeDAO();
            List<HomeDTO> homeList = dao.getAllHomes(userId, roleName); 

            request.setAttribute("HOME_LIST", homeList);
            request.getRequestDispatcher("home-list.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().print("<h2 style='color:red;'>🚨 Lỗi hệ thống: " + e.getMessage() + "</h2>");
        }
    }
}
