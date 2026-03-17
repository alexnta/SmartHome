package com.smarthome.controller.device;

import com.smarthome.dao.DeviceDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "DeleteDeviceServlet", urlPatterns = {"/DeleteDeviceServlet"})
public class DeleteDeviceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String idString = request.getParameter("id");

            if (idString != null && !idString.isEmpty()) {
                int deviceId = Integer.parseInt(idString);
                
                DeviceDAO dao = new DeviceDAO();
                dao.deleteDevice(deviceId);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=DeviceList");
        }
    }
}
