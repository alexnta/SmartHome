package com.smarthome.controller.room;

import com.smarthome.dao.RoomDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ToggleRoomServlet", urlPatterns = {"/ToggleRoomServlet"})
public class ToggleRoomServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int roomId = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            RoomDAO dao = new RoomDAO();
            dao.toggleRoomStatus(roomId, status);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=RoomList");
        }
    }
}