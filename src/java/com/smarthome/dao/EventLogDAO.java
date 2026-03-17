package com.smarthome.dao;

import com.smarthome.dto.EventLogDTO;
import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class EventLogDAO {

    public List<EventLogDTO> getRecentEvents(int userId, String roleName) throws Exception {
        List<EventLogDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT TOP 500 e.event_id, e.device_id, "
                + "CONCAT(d.name, ' (', d.serial_no, ')') AS device_name, "
                + "r.name AS room_name, h.name AS home_name, "
                + "e.event_type, e.event_value, e.ts "
                + "FROM EventLog e "
                + "LEFT JOIN Device d ON e.device_id = d.device_id "
                + "LEFT JOIN Room r ON d.room_id = r.room_id "
                + "LEFT JOIN Home h ON r.home_id = h.home_id "
                + "WHERE 1=1 ";

        if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
            sql += " AND h.owner_user_id = ? ";
        }
        sql += " ORDER BY e.ts DESC";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    ptm.setInt(1, userId);
                }
                rs = ptm.executeQuery();
                while (rs.next()) {
                    list.add(new EventLogDTO(
                            rs.getInt("event_id"),
                            rs.getInt("device_id"),
                            rs.getString("device_name") != null ? rs.getString("device_name") : "Không rõ thiết bị",
                            rs.getString("room_name") != null ? rs.getString("room_name") : "Không rõ phòng",
                            rs.getString("home_name") != null ? rs.getString("home_name") : "Không rõ nhà",
                            rs.getString("event_type"),
                            rs.getString("event_value"),
                            rs.getString("ts"),
                            "Hệ thống"
                    ));
                }
            }
        } finally {
            if (rs != null) {
                rs.close();
            }
            if (ptm != null) {
                ptm.close();
            }
            if (conn != null) {
                conn.close();
            }
        }
        return list;
    }

    public List<EventLogDTO> searchEvents(int userId, String roleName, String fromDate, String toDate, String eventType) throws Exception {
        List<EventLogDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT TOP 500 e.event_id, e.device_id, "
                + "CONCAT(d.name, ' (', d.serial_no, ')') AS device_name, "
                + "r.name AS room_name, h.name AS home_name, "
                + "e.event_type, e.event_value, e.ts "
                + "FROM EventLog e "
                + "LEFT JOIN Device d ON e.device_id = d.device_id "
                + "LEFT JOIN Room r ON d.room_id = r.room_id "
                + "LEFT JOIN Home h ON r.home_id = h.home_id "
                + "WHERE 1=1 ";

        if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
            sql += " AND h.owner_user_id = ? ";
        }
        if (fromDate != null && !fromDate.trim().isEmpty()) {
            sql += " AND e.ts >= ? ";
        }
        if (toDate != null && !toDate.trim().isEmpty()) {
            sql += " AND e.ts <= ? ";
        }
        if (eventType != null && !eventType.trim().isEmpty() && !eventType.equals("ALL")) {
            sql += " AND e.event_type LIKE ? ";
        }

        sql += " ORDER BY e.ts DESC";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                int paramIndex = 1;
                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    ptm.setInt(paramIndex++, userId);
                }
                if (fromDate != null && !fromDate.trim().isEmpty()) {
                    ptm.setString(paramIndex++, fromDate + " 00:00:00");
                }
                if (toDate != null && !toDate.trim().isEmpty()) {
                    ptm.setString(paramIndex++, toDate + " 23:59:59");
                }
                if (eventType != null && !eventType.trim().isEmpty() && !eventType.equals("ALL")) {
                    ptm.setString(paramIndex++, "%" + eventType + "%");
                }

                rs = ptm.executeQuery();
                while (rs.next()) {
                    list.add(new EventLogDTO(
                            rs.getInt("event_id"), rs.getInt("device_id"),
                            rs.getString("device_name") != null ? rs.getString("device_name") : "N/A",
                            rs.getString("room_name") != null ? rs.getString("room_name") : "N/A",
                            rs.getString("home_name") != null ? rs.getString("home_name") : "N/A",
                            rs.getString("event_type"), rs.getString("event_value"),
                            rs.getString("ts"), "Hệ thống"
                    ));
                }
            }
        } finally {
            if (rs != null) {
                rs.close();
            }
            if (ptm != null) {
                ptm.close();
            }
            if (conn != null) {
                conn.close();
            }
        }
        return list;
    }

    public boolean insertNewEvent(int deviceId, String eventType, String eventValue) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;
        String sql = "INSERT INTO EventLog (device_id, event_type, event_value, ts) VALUES (?, ?, ?, CURRENT_TIMESTAMP)";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, deviceId);
                ptm.setString(2, eventType);
                ptm.setString(3, eventValue);
                check = ptm.executeUpdate() > 0;
            }
        } finally {
            if (ptm != null) {
                ptm.close();
            }
            if (conn != null) {
                conn.close();
            }
        }
        return check;
    }

    public LocalDateTime getLatestStartTime(int deviceId, String eventValue) throws Exception {
        LocalDateTime startTime = null;
        String sql = "SELECT TOP 1 ts FROM EventLog "
                + "WHERE device_id = ? AND event_value = ? "
                + "ORDER BY ts DESC";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {
            ptm.setInt(1, deviceId);
            ptm.setString(2, eventValue);
            ResultSet rs = ptm.executeQuery();
            if (rs.next()) {
                startTime = rs.getTimestamp("ts").toLocalDateTime();
            }
        }
        return startTime;
    }
}
