package com.smarthome.dao;

import com.smarthome.dto.DeviceDTO;
import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DeviceDAO {

    public List<DeviceDTO> getAllDevices(int userId, String roleName) throws Exception {
        List<DeviceDTO> list = new ArrayList<>();
        String sql = "SELECT d.*, r.name as roomName, h.name as homeName "
                + "FROM Device d "
                + "LEFT JOIN Room r ON d.room_id = r.room_id "
                + "LEFT JOIN Home h ON r.home_id = h.home_id ";

        boolean isStaff = "Admin".equalsIgnoreCase(roleName) || "Technician".equalsIgnoreCase(roleName);

        if (!isStaff) {
            sql += " WHERE h.owner_user_id = ?";
        }

        try ( Connection conn = com.smarthome.utils.DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {

            if (!isStaff) {
                ptm.setInt(1, userId);
            }

            try ( ResultSet rs = ptm.executeQuery()) {
                while (rs.next()) {
                    DeviceDTO device = new DeviceDTO();
                    device.setDeviceId(rs.getInt("device_id"));
                    device.setName(rs.getString("name"));
                    device.setDeviceType(rs.getString("device_type"));
                    device.setSerialNo(rs.getString("serial_no"));
                    device.setVendor(rs.getString("vendor"));
                    device.setStatus(rs.getString("status"));
                    device.setActive(rs.getBoolean("is_active"));

                    String rName = rs.getString("roomName");
                    device.setRoomName(rName != null ? rName : "Chưa xếp phòng");

                    String hName = rs.getString("homeName");
                    device.setHomeName(hName != null ? hName : "Hệ thống");

                    list.add(device);
                }
            }
        } catch (Exception e) {
            System.out.println("Lỗi tại getAllDevices: " + e.getMessage());
            throw e;
        }
        return list;
    }

    public boolean insertDevice(DeviceDTO device) throws SQLException, ClassNotFoundException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;
        
        String sql = "INSERT INTO Device (room_id, name, device_type, serial_no, vendor, status, is_active) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);

                if (device.getRoomId() > 0) {
                    ptm.setInt(1, device.getRoomId());
                } else {
                    ptm.setNull(1, java.sql.Types.INTEGER);
                }

                ptm.setString(2, device.getName());
                ptm.setString(3, device.getDeviceType());
                ptm.setString(4, device.getSerialNo());
                ptm.setString(5, device.getVendor());
                ptm.setString(6, device.getStatus());
                ptm.setBoolean(7, device.isActive());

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

    public boolean deleteDevice(int deviceId) throws SQLException, ClassNotFoundException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;

        String sql = "UPDATE Device SET is_active = 0 WHERE device_id = ?";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, deviceId);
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

    public DeviceDTO getDeviceById(int deviceId) throws SQLException, ClassNotFoundException {
        DeviceDTO device = null;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT device_id, room_id, name, device_type, serial_no, vendor, status, is_active "
                + "FROM Device WHERE device_id = ?";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, deviceId);
                rs = ptm.executeQuery();

                if (rs.next()) {
                    device = new DeviceDTO();

                    device.setDeviceId(rs.getInt("device_id"));
                    device.setRoomId(rs.getInt("room_id"));
                    device.setName(rs.getString("name"));
                    device.setDeviceType(rs.getString("device_type"));
                    device.setSerialNo(rs.getString("serial_no"));
                    device.setVendor(rs.getString("vendor"));
                    device.setStatus(rs.getString("status"));
                    device.setActive(rs.getBoolean("is_active"));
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
        return device;
    }

    public boolean updateDevice(DeviceDTO device) throws SQLException, ClassNotFoundException {
        boolean check = false;
        Connection conn = null;
        PreparedStatement ptm = null;

        String sql = "UPDATE Device SET name = ?, room_id = ?, device_type = ?, "
                + "serial_no = ?, vendor = ?, status = ?, is_active = ? "
                + "WHERE device_id = ?";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);

                ptm.setString(1, device.getName());

                if (device.getRoomId() > 0) {
                    ptm.setInt(2, device.getRoomId());
                } else {
                    ptm.setNull(2, java.sql.Types.INTEGER);
                }

                ptm.setString(3, device.getDeviceType());
                ptm.setString(4, device.getSerialNo());
                ptm.setString(5, device.getVendor());
                ptm.setString(6, device.getStatus());
                ptm.setBoolean(7, device.isActive());

                ptm.setInt(8, device.getDeviceId());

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

    public boolean changeDeviceStatus(int deviceId, String newStatus, String eventType) throws Exception {
        Connection conn = null;
        PreparedStatement ptmUpdate = null;
        PreparedStatement ptmLog = null;
        boolean check = false;

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                conn.setAutoCommit(false);

                String sqlUpdate = "UPDATE Device SET status = ? WHERE device_id = ?";
                ptmUpdate = conn.prepareStatement(sqlUpdate);
                ptmUpdate.setString(1, newStatus);
                ptmUpdate.setInt(2, deviceId);
                int rowUpdate = ptmUpdate.executeUpdate();

                String sqlLog = "INSERT INTO EventLog (device_id, event_type, event_value) VALUES (?, ?, ?)";
                ptmLog = conn.prepareStatement(sqlLog);
                ptmLog.setInt(1, deviceId);
                ptmLog.setString(2, eventType);
                ptmLog.setString(3, newStatus); 
                int rowLog = ptmLog.executeUpdate();

                if (rowUpdate > 0 && rowLog > 0) {
                    conn.commit(); 
                    check = true;
                } else {
                    conn.rollback();
                }
            }
        } catch (Exception e) {
            if (conn != null) {
                conn.rollback();
            }
            
            throw e; 
        } finally {
            if (ptmLog != null) {
                ptmLog.close();
            }
            if (ptmUpdate != null) {
                ptmUpdate.close();
            }
            if (conn != null) {
                conn.setAutoCommit(true); 
                conn.close();
            }
        }
        return check;
    }
    
    public java.util.Map<Integer, Integer> getDeviceHealthCounts(int userId, String roleName) throws Exception {
        java.util.Map<Integer, Integer> counts = new java.util.HashMap<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT d.is_active, COUNT(*) as cnt FROM Device d "
                   + "LEFT JOIN Room r ON d.room_id = r.room_id "
                   + "LEFT JOIN Home h ON r.home_id = h.home_id ";

        boolean isStaff = "Admin".equalsIgnoreCase(roleName) || "Technician".equalsIgnoreCase(roleName);
        if (!isStaff) {
            sql += "WHERE h.owner_user_id = ? ";
        }
        sql += "GROUP BY d.is_active";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                if (!isStaff) ptm.setInt(1, userId);
                
                rs = ptm.executeQuery();
                while (rs.next()) {
                    counts.put(rs.getInt("is_active"), rs.getInt("cnt"));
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
