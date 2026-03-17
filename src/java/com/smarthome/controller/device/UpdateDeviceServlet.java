package com.smarthome.controller.device;

import com.smarthome.dao.DeviceDAO;
import com.smarthome.dto.DeviceDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "UpdateDeviceServlet", urlPatterns = {"/UpdateDeviceServlet"})
public class UpdateDeviceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.isEmpty()) {
                int deviceId = Integer.parseInt(idStr);

                DeviceDAO dao = new DeviceDAO();
                DeviceDTO device = dao.getDeviceById(deviceId);

                if (device != null) {
                    request.setAttribute("DEVICE_INFO", device);
                    request.getRequestDispatcher("edit-device.jsp").forward(request, response);
                } else {
                    response.sendRedirect("device-list");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        try {
            int deviceId = Integer.parseInt(request.getParameter("txtDeviceId"));

            String name = request.getParameter("txtName");
            String deviceType = request.getParameter("ddlDeviceType");
            String serialNo = request.getParameter("txtSerialNo");
            String vendor = request.getParameter("txtVendor");
            String status = request.getParameter("ddlStatus");
            int roomId = Integer.parseInt(request.getParameter("txtRoomId"));

            boolean isActive = "true".equals(request.getParameter("ddlIsActive"));

            DeviceDTO device = new DeviceDTO();
            device.setDeviceId(deviceId);
            device.setRoomId(roomId);
            device.setName(name);
            device.setDeviceType(deviceType);
            device.setSerialNo(serialNo);
            device.setVendor(vendor);
            device.setStatus(status);
            device.setActive(isActive);

            DeviceDAO dao = new DeviceDAO();
            dao.updateDevice(device);

            response.sendRedirect("DeviceListServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Lỗi cập nhật: " + e.getMessage());
        }
    }
}
