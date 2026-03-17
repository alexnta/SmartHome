package com.smarthome.dao;

import com.smarthome.dto.HomeDTO;
import com.smarthome.dto.RoomDTO;
import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    public List<RoomDTO> getAllRooms(int userId, String roleName) throws Exception {
        List<RoomDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                StringBuilder sql = new StringBuilder(
                        "SELECT r.*, h.name as homeName FROM Room r JOIN Home h ON r.home_id = h.home_id"
                );

                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    sql.append(" WHERE h.owner_user_id = ?");
                }

                ptm = conn.prepareStatement(sql.toString());
                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    ptm.setInt(1, userId);
                }

                rs = ptm.executeQuery();
                while (rs.next()) {
                    RoomDTO room = new RoomDTO();
                    room.setRoomId(rs.getInt("room_id"));
                    room.setName(rs.getString("name"));
                    room.setFloor(rs.getString("floor"));
                    room.setHomeName(rs.getString("homeName"));
                    room.setRoomType(rs.getString("room_type"));
                    room.setStatus(rs.getString("status"));
                    list.add(room);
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

    public List<HomeDTO> getAllHomesForDropdown() throws Exception {
        List<HomeDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        
        String sql = "SELECT home_id, name FROM Home WHERE status = 'Active'";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                rs = ptm.executeQuery();
                while (rs.next()) {
                    com.smarthome.dto.HomeDTO home = new com.smarthome.dto.HomeDTO();

                    home.setHomeId(rs.getInt("home_id"));
                    home.setName(rs.getString("name"));

                    list.add(home);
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

    public boolean addRoom(int homeId, String name, String floor, String roomType) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;

        String sql = "INSERT INTO Room (home_id, name, floor, room_type, status) VALUES (?, ?, ?, ?, '1')";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, homeId);
                ptm.setString(2, name);
                ptm.setString(3, floor);
                ptm.setString(4, roomType);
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

    public RoomDTO getRoomById(int roomId) throws Exception {
        RoomDTO room = null;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        String sql = "SELECT r.room_id, r.home_id, h.name AS home_name, r.name, r.floor, r.room_type, r.status "
                + "FROM Room r LEFT JOIN Home h ON r.home_id = h.home_id "
                + "WHERE r.room_id = ?";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, roomId);
                rs = ptm.executeQuery();
                if (rs.next()) {
                    room = new RoomDTO(
                            rs.getInt("room_id"), rs.getInt("home_id"), rs.getString("home_name"),
                            rs.getString("name"), rs.getString("floor"),
                            rs.getString("room_type"), rs.getString("status")
                    );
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
        return room;
    }

    public boolean updateRoom(int roomId, int homeId, String name, String floor, String roomType) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;
        String sql = "UPDATE Room SET home_id = ?, name = ?, floor = ?, room_type = ? WHERE room_id = ?";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, homeId);
                ptm.setString(2, name);
                ptm.setString(3, floor);
                ptm.setString(4, roomType);
                ptm.setInt(5, roomId);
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

    public boolean toggleRoomStatus(int roomId, String currentStatus) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                String newStatus = "Active";
                if (currentStatus.equals("1") || currentStatus.equalsIgnoreCase("Active") || currentStatus.equalsIgnoreCase("Đang dùng")) {
                    newStatus = "Inactive";
                }

                String sql = "UPDATE Room SET status = ? WHERE room_id = ?";
                ptm = conn.prepareStatement(sql);
                ptm.setString(1, newStatus);
                ptm.setInt(2, roomId);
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
}
