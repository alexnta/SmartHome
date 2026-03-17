package com.smarthome.controller.device;

import com.smarthome.dao.DeviceDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ToggleDeviceServlet", urlPatterns = {"/ToggleDeviceServlet"})
public class ToggleDeviceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            int deviceId = Integer.parseInt(request.getParameter("id"));
            String currentStatus = request.getParameter("status");
            
            String newStatus = "";
            String eventType = "";

            if ("Off".equals(currentStatus)) {
                newStatus = "On";
                eventType = "LightOn"; // Giả sử là đèn
            } else if ("On".equals(currentStatus)) {
                newStatus = "Off";
                eventType = "LightOff";
            } else if ("Locked".equals(currentStatus)) {
                newStatus = "Unlocked";
                eventType = "DoorUnlock"; // Khóa cửa
            } else if ("Unlocked".equals(currentStatus)) {
                newStatus = "Locked";
                eventType = "DoorLock";
            } else if ("Closed".equals(currentStatus)) {
                newStatus = "Open";
                eventType = "DoorOpen"; // Cảm biến cửa
            } else if ("Open".equals(currentStatus)) {
                newStatus = "Closed";
                eventType = "DoorClose";
            }else if ("Active".equals(currentStatus)) {
                newStatus = "Inactive";
                eventType = "UnableSensor";
            }else if ("Inactive".equals(currentStatus)) {
                newStatus = "Active";
                eventType = "AbleSensor";
            }else if ("Online".equals(currentStatus)) {
                newStatus = "Offline";
                eventType = "TurnOffLight";
            }else if ("Offline".equals(currentStatus)) {
                newStatus = "Online";
                eventType = "TurnOnLight";
            }else if ("Active".equals(currentStatus)) {
                newStatus = "Inactive";
                eventType = "UnableSensor";
            }else if ("Inactive".equals(currentStatus)) {
                newStatus = "Active";
                eventType = "AbleSensor";

            } else if ("Active".equals(currentStatus)) {
                newStatus = "Standby";
                eventType = "EnterStandby";
                
            } else if ("Inactive".equals(currentStatus) || "Standby".equals(currentStatus) 
                    || "Sleep".equals(currentStatus) || "PowerSaving".equals(currentStatus)) {
                newStatus = "Active";
                eventType = "WakeUpDevice";
                
            } else if ("Watering".equals(currentStatus) || "In-Use".equals(currentStatus)) {
                newStatus = "Standby";
                eventType = "StopOperation";
                
            } else if ("Alert".equals(currentStatus) || "Warning".equals(currentStatus) 
                    || "Error".equals(currentStatus) || "Tampered".equals(currentStatus)) {
                newStatus = "Active";
                eventType = "ResetAlarm";
            }
            
            if (!newStatus.isEmpty()) {
                DeviceDAO dao = new DeviceDAO();
                dao.changeDeviceStatus(deviceId, newStatus, eventType);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            response.sendRedirect("MainController?action=DeviceList");
        }
    }
}