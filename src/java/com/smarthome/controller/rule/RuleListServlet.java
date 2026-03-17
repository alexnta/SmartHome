package com.smarthome.controller.rule;

import com.smarthome.dao.RuleDAO;
import com.smarthome.dto.RuleDTO;
import com.smarthome.dto.UserDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "RuleListServlet", urlPatterns = {"/RuleListServlet"})
public class RuleListServlet extends HttpServlet {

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
            RuleDAO dao = new RuleDAO();
            
            List<RuleDTO> list = dao.getAllRules(loginUser.getUserId(), loginUser.getRoleName());
            
            request.setAttribute("RULE_LIST", list);
            request.getRequestDispatcher("rule-management.jsp").forward(request, response);
            
        } catch (Exception e) {
            log("Error at RuleListServlet: " + e.getMessage());
            response.sendRedirect("error.jsp");
        }
    }
}