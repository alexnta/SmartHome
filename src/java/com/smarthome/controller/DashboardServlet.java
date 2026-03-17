package com.smarthome.controller;

import com.smarthome.dao.AlertDAO;
import com.smarthome.dao.DashboardDAO;
import com.smarthome.dto.UserDTO;
import java.io.IOException;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "DashboardServlet", urlPatterns = {"/DashboardServlet"})
public class DashboardServlet extends HttpServlet {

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

            DashboardDAO dashDao = new DashboardDAO();
            Map<String, Integer> stats = dashDao.getSystemStats(userId, roleName);

            AlertDAO alertDao = new AlertDAO();
            int newAlertsCount = alertDao.countNewAlerts(userId, roleName);
            
            // statistics
            if ("Admin".equals(roleName) || "Technician".equals(roleName)) {
                
                if (stats == null) stats = new java.util.HashMap<>();

                Map<String, Integer> alertCounts = alertDao.getAlertStatusCounts(userId, roleName);
                int aNew = alertCounts.getOrDefault("New", 0) + alertCounts.getOrDefault("Open", 0);
                int aAck = alertCounts.getOrDefault("Ack", 0) + alertCounts.getOrDefault("Assigned", 0);
                int aDone = alertCounts.getOrDefault("Resolved", 0) + alertCounts.getOrDefault("Closed", 0);
                int aTotal = aNew + aAck + aDone;

                stats.put("alertNew", safePercent(aNew, aTotal));
                stats.put("alertAck", safePercent(aAck, aTotal));
                stats.put("alertDone", safePercent(aDone, aTotal));

                com.smarthome.dao.DeviceDAO deviceDao = new com.smarthome.dao.DeviceDAO();
                Map<Integer, Integer> deviceCounts = deviceDao.getDeviceHealthCounts(userId, roleName);
                int dActive = deviceCounts.getOrDefault(1, 0); // 1 = is_active
                int dOffline = deviceCounts.getOrDefault(0, 0); // 0 = inactive
                int dTotal = dActive + dOffline;

                stats.put("deviceActive", safePercent(dActive, dTotal));
                stats.put("deviceOffline", safePercent(dOffline, dTotal));

                // admin only 
                if ("Admin".equals(roleName)) {
                    com.smarthome.dao.UserDAO userDao = new com.smarthome.dao.UserDAO();
                    Map<String, Integer> userCounts = userDao.getUserRoleCounts();
                    
                    int uAdmin = userCounts.getOrDefault("Admin", 0);
                    int uTech = userCounts.getOrDefault("Technician", 0);

                    int uOther = 0;
                    for (Map.Entry<String, Integer> entry : userCounts.entrySet()) {
                        if (!"Admin".equals(entry.getKey()) && !"Technician".equals(entry.getKey())) {
                            uOther += entry.getValue();
                        }
                    }
                    int uTotal = uAdmin + uTech + uOther;

                    stats.put("userAdmin", safePercent(uAdmin, uTotal));
                    stats.put("userTech", safePercent(uTech, uTotal));
                    stats.put("userOther", safePercent(uOther, uTotal));
                }
            }
            
            request.setAttribute("DASHBOARD_STATS", stats);
            request.setAttribute("NEW_ALERTS_COUNT", newAlertsCount); 

        } catch (Exception e) {
            log("Error at DashboardServlet: " + e.getMessage());
            e.printStackTrace();
        } finally {
            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
        }
    }
    
    private int safePercent(int part, int total) {
        if (total == 0) return 0;
        return (int) Math.round((double) part / total * 100);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
