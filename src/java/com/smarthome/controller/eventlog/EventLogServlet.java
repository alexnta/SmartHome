package com.smarthome.controller.eventlog;

import com.smarthome.dao.EventLogDAO;
import com.smarthome.dto.EventLogDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "EventLogServlet", urlPatterns = {"/EventLogServlet"})
public class EventLogServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("LOGIN_USER") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {

            com.smarthome.dto.UserDTO loginUser = (com.smarthome.dto.UserDTO) session.getAttribute("LOGIN_USER");
            int userId = loginUser.getUserId();
            String roleName = loginUser.getRoleName();

            String fromDate = request.getParameter("fromDate");
            String toDate = request.getParameter("toDate");
            String eventType = request.getParameter("eventType");
            String action = request.getParameter("action");

            EventLogDAO dao = new EventLogDAO();
            List<EventLogDTO> eventList;

            if ((fromDate != null && !fromDate.isEmpty())
                    || (toDate != null && !toDate.isEmpty())
                    || (eventType != null && !eventType.isEmpty())) {

                eventList = dao.searchEvents(userId, roleName, fromDate, toDate, eventType);
            } else {
                eventList = dao.getRecentEvents(userId, roleName);
            }

            if ("export".equals(action)) {
                response.setContentType("text/csv; charset=UTF-8");
                response.setHeader("Content-Disposition", "attachment; filename=\"SmartHome_EventLogs.csv\"");

                java.io.PrintWriter out = response.getWriter();
                out.write('\ufeff'); // Ký tự BOM cho tiếng Việt

                out.println("Thời Gian,Nguồn,Sự Kiện,Chi Tiết,Thiết Bị,Phòng,Ngôi Nhà");

                if (eventList != null) {
                    for (EventLogDTO e : eventList) {
                        out.println(e.getTimestamp()+ "," + e.getSource() + ","
                                + e.getEventType() + "," + e.getEventValue() + ","
                                + e.getDeviceName() + "," + e.getRoomName() + "," + e.getHomeName());
                    }
                }
                out.flush();
                return;
            }

            request.setAttribute("EVENT_LIST", eventList);
            request.getRequestDispatcher("event-log.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            log("Error at EventLogServlet: " + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }
}
