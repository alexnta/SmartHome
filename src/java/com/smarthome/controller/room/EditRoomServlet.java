package com.smarthome.controller.room;

import com.smarthome.dao.RoomDAO;
import com.smarthome.dto.HomeDTO;
import com.smarthome.dto.RoomDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EditRoomServlet", urlPatterns = {"/EditRoomServlet"})
public class EditRoomServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int roomId = Integer.parseInt(request.getParameter("id"));
            RoomDAO dao = new RoomDAO();

            RoomDTO room = dao.getRoomById(roomId);
            List<HomeDTO> homeList = dao.getAllHomesForDropdown();

            request.setAttribute("ROOM_INFO", room);
            request.setAttribute("HOME_LIST", homeList);
            request.getRequestDispatcher("edit-room.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        try {
            int roomId = Integer.parseInt(request.getParameter("txtRoomId"));
            int homeId = Integer.parseInt(request.getParameter("ddlHome"));
            String name = request.getParameter("txtRoomName");
            String floor = request.getParameter("txtFloor");
            String roomType = request.getParameter("ddlRoomType");

            RoomDAO dao = new RoomDAO();
            dao.updateRoom(roomId, homeId, name, floor, roomType);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=RoomList");
        }
    }
}
