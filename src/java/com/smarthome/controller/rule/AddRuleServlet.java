package com.smarthome.controller;

import com.smarthome.dao.DeviceDAO;
import com.smarthome.dao.RuleDAO;
import com.smarthome.dto.DeviceDTO;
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

@WebServlet(name = "AddRuleServlet", urlPatterns = {"/AddRuleServlet"})
public class AddRuleServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        UserDTO loginUser = (UserDTO) session.getAttribute("LOGIN_USER");

        try {
            String ruleName = request.getParameter("ruleName");
            String deviceId = request.getParameter("deviceId");
            String targetValue = request.getParameter("targetValue");
            String maxMins = request.getParameter("maxMins");
            String severity = request.getParameter("severity");

            String conditionText = "device_id:" + deviceId + "|target_value:" + targetValue + "|max_mins:" + maxMins;

            RuleDTO dto = new RuleDTO();
            dto.setRuleName(ruleName);
            dto.setConditionJson(conditionText);
            dto.setSeverity(severity);
            dto.setTriggerType("Threshold");
            dto.setIsActive(true);

            RuleDAO dao = new RuleDAO();
            
            boolean check = dao.insertRule(dto, loginUser.getUserId());

            if (check) {
                response.sendRedirect("MainController?action=RuleList");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        UserDTO loginUser = (UserDTO) session.getAttribute("LOGIN_USER");

        try {
            DeviceDAO deviceDao = new DeviceDAO();

            List<DeviceDTO> myDevices = deviceDao.getAllDevices(loginUser.getUserId(), loginUser.getRoleName());

            System.out.println("DEBUG: User " + loginUser.getUserId() + " có " + myDevices.size() + " thiết bị.");

            request.setAttribute("DEVICE_LIST", myDevices);

            request.getRequestDispatcher("add-rule.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
