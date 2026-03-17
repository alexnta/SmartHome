package com.smarthome.controller.room;

import com.smarthome.dao.RoomDAO;
import com.smarthome.dto.HomeDTO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "AddRoomServlet", urlPatterns = {"/AddRoomServlet"})
public class AddRoomServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            RoomDAO dao = new RoomDAO();
            List<HomeDTO> homeList = dao.getAllHomesForDropdown();
            request.setAttribute("HOME_LIST", homeList);
            request.getRequestDispatcher("add-room.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().print("<h2 style='color:red;'>🚨 Lỗi ở form Thêm Phòng: " + e.getMessage() + "</h2>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            int homeId = Integer.parseInt(request.getParameter("ddlHome"));
            String roomName = request.getParameter("txtRoomName");
            String floor = request.getParameter("txtFloor");
            String roomType = request.getParameter("ddlRoomType");
            
            RoomDAO dao = new RoomDAO();
            dao.addRoom(homeId, roomName, floor, roomType);
            
        } catch (Exception e) {
            e.printStackTrace();
            
        } finally {
            response.sendRedirect("MainController?action=RoomList");
            
        }
    }
}