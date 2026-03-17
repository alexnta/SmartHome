package com.smarthome.controller.device;

import com.smarthome.dao.DeviceDAO;
import com.smarthome.dao.RoomDAO;
import com.smarthome.dto.DeviceDTO;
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

@WebServlet(name = "AddDeviceServlet", urlPatterns = {"/AddDeviceServlet"})
public class AddDeviceServlet extends HttpServlet {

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
            List<RoomDTO> list = dao.getAllRooms(userId, roleName);

            request.setAttribute("ROOM_LIST", list);
            request.getRequestDispatcher("add-device.jsp").forward(request, response);

        } catch (Exception e) {
            log("Error at AddDeviceServlet (doGet): " + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String name = request.getParameter("txtName");
            String deviceType = request.getParameter("ddlDeviceType");
            String serialNo = request.getParameter("txtSerialNo");
            String vendor = request.getParameter("txtVendor");
            String status = request.getParameter("ddlStatus");

            String roomIdStr = request.getParameter("txtRoomId");
            int roomId = (roomIdStr != null && !roomIdStr.isEmpty()) ? Integer.parseInt(roomIdStr) : 0;

            DeviceDTO newDevice = new DeviceDTO(roomId, name, deviceType, serialNo, vendor, status, true);

            DeviceDAO dao = new DeviceDAO();
            boolean isSuccess = dao.insertDevice(newDevice);

            if (isSuccess) {
                response.sendRedirect("DeviceListServlet");
            } else {
                request.setAttribute("ERROR", "Mã Serial đã tồn tại hoặc lỗi hệ thống!");
                doGet(request, response); 
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("ERROR", "Lỗi dữ liệu: " + e.getMessage());
            doGet(request, response);
        }
    }
}
