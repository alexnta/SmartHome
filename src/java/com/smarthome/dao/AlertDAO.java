package com.smarthome.dao;

import com.smarthome.dto.AlertDTO;
import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AlertDAO {

    public List<AlertDTO> getAllAlerts(int userId, String roleName) throws Exception {
        List<AlertDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT a.*, d.name AS device_name, r.name AS room_name, h.name AS home_name "
                + "FROM Alert a "
                + "LEFT JOIN Device d ON a.device_id = d.device_id "
                + "LEFT JOIN Room r ON d.room_id = r.room_id "
                + "LEFT JOIN Home h ON r.home_id = h.home_id "
                + "WHERE 1=1 ";

        if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
            sql += " AND h.owner_user_id = ? ";
        }
        sql += " ORDER BY a.created_at DESC";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    ptm.setInt(1, userId);
                }
                rs = ptm.executeQuery();
                while (rs.next()) {
                    AlertDTO dto = new AlertDTO(
                            rs.getInt("alert_id"),
                            rs.getInt("device_id"),
                            rs.getString("device_name"),
                            rs.getString("room_name"),
                            rs.getString("home_name"), 
                            rs.getString("alert_type"),
                            rs.getString("message"),
                            rs.getString("status"),
                            rs.getString("created_at")
                    );
                    list.add(dto);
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

    public boolean updateAlertStatus(int alertId, String newStatus) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;
        String sql = "UPDATE Alert SET status = ? WHERE alert_id = ?";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setString(1, newStatus);
                ptm.setInt(2, alertId);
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

    public boolean createAutoAlert(int deviceId, String alertType, String message) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;

        String sql = "INSERT INTO Alert (device_id, alert_type, message, status, created_at) "
                + "VALUES (?, ?, ?, 'New', CURRENT_TIMESTAMP)";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, deviceId);
                ptm.setString(2, alertType);
                ptm.setString(3, message);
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

    public int countNewAlerts(int userId, String roleName) throws Exception {
        int count = 0;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT COUNT(*) FROM Alert a "
                + "JOIN Home h ON a.home_id = h.home_id "
                + "WHERE (a.status = 'New' OR a.status = 'Open')";

        if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
            sql += " AND h.owner_user_id = ?";
        }

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    ptm.setInt(1, userId);
                }
                rs = ptm.executeQuery();
                if (rs.next()) {
                    count = rs.getInt(1);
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
        return count;
    }
    
    public java.util.Map<String, Integer> getAlertStatusCounts(int userId, String roleName) throws Exception {
        java.util.Map<String, Integer> counts = new java.util.HashMap<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT a.status, COUNT(*) as cnt FROM Alert a "
                   + "LEFT JOIN Device d ON a.device_id = d.device_id "
                   + "LEFT JOIN Room r ON d.room_id = r.room_id "
                   + "LEFT JOIN Home h ON r.home_id = h.home_id ";

        if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
            sql += "WHERE h.owner_user_id = ? ";
        }
        sql += "GROUP BY a.status";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    ptm.setInt(1, userId);
                }
                rs = ptm.executeQuery();
                while (rs.next()) {
                    counts.put(rs.getString("status"), rs.getInt("cnt"));
                }
            }
        } finally {
            if (rs != null) rs.close();
            if (ptm != null) ptm.close();
            if (conn != null) conn.close();
        }
        return counts;
    }
}
