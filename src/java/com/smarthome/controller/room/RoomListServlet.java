package com.smarthome.controller.room;

import com.smarthome.dao.RoomDAO;
import com.smarthome.dto.RoomDTO;
import com.smarthome.dto.UserDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "RoomListServlet", urlPatterns = {"/RoomListServlet"})
public class RoomListServlet extends HttpServlet {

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

            RoomDAO dao = new RoomDAO();
            List<RoomDTO> roomList = dao.getAllRooms(userId, roleName);

            request.setAttribute("ROOM_LIST", roomList);
            request.getRequestDispatcher("room-list.jsp").forward(request, response);

        } catch (Exception e) {
            log("Error at RoomListServlet: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
