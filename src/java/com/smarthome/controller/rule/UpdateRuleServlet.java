package com.smarthome.controller.rule;

import com.smarthome.dao.RuleDAO;
import com.smarthome.dto.UserDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "UpdateRuleServlet", urlPatterns = {"/UpdateRuleServlet"})
public class UpdateRuleServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserDTO loginUser = (UserDTO) session.getAttribute("LOGIN_USER");

        if (loginUser == null || "View".equalsIgnoreCase(loginUser.getRoleName())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền thực hiện thao tác này!");
            return;
        }

        String action = request.getParameter("action");
        String ruleIdStr = request.getParameter("ruleId");
        RuleDAO dao = new RuleDAO();

        try {
            if (ruleIdStr != null) {
                int ruleId = Integer.parseInt(ruleIdStr);

                if ("UpdateRuleContent".equals(action)) {
                    String newJson = request.getParameter("conditionJson");
                    dao.updateRuleCondition(ruleId, newJson);
                }
                else if ("ToggleRule".equals(action)) {
                    boolean currentStatus = Boolean.parseBoolean(request.getParameter("currentStatus"));
                    dao.toggleRuleStatus(ruleId, !currentStatus);
                }
            }
        } catch (Exception e) {
            log("Error at UpdateRuleServlet: " + e.getMessage());
        } finally {
            response.sendRedirect("RuleListServlet");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
