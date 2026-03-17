package com.smarthome.dao;

import com.smarthome.dto.HomeDTO;
import com.smarthome.dto.UserDTO;
import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class HomeDAO {

    public List<HomeDTO> getAllHomes(int userId, String roleName) throws Exception {
        List<HomeDTO> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                StringBuilder sql = new StringBuilder("SELECT home_id, code, name, address_text, status FROM Home");

                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    sql.append(" WHERE owner_user_id = ?");
                }

                sql.append(" ORDER BY code ASC");

                ptm = conn.prepareStatement(sql.toString());

                if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                    ptm.setInt(1, userId);
                }

                rs = ptm.executeQuery();
                while (rs.next()) {
                    list.add(new HomeDTO(
                            rs.getInt("home_id"),
                            rs.getString("code"),
                            rs.getString("name"),
                            rs.getString("address_text"),
                            rs.getString("status")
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

    public boolean addHome(String code, String name, String addressText) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;

        String sql = "INSERT INTO Home (code, name, address_text, status, created_at) VALUES (?, ?, ?, 'Active', CURRENT_TIMESTAMP)";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setString(1, code);
                ptm.setString(2, name);
                ptm.setString(3, addressText);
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

    public HomeDTO getHomeById(int homeId) throws Exception {
        HomeDTO home = null;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        String sql = "SELECT home_id, code, name, address_text, status FROM Home WHERE home_id = ?";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, homeId);
                rs = ptm.executeQuery();
                if (rs.next()) {
                    home = new HomeDTO(
                            rs.getInt("home_id"), rs.getString("code"),
                            rs.getString("name"), rs.getString("address_text"), rs.getString("status")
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
        return home;
    }

    public boolean updateHome(int homeId, String code, String name, String addressText) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;
        String sql = "UPDATE Home SET code = ?, name = ?, address_text = ? WHERE home_id = ?";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setString(1, code);
                ptm.setString(2, name);
                ptm.setString(3, addressText);
                ptm.setInt(4, homeId);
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

    public boolean toggleHomeStatus(int homeId, String currentStatus) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                String newStatus = "Active";
                if (currentStatus.equalsIgnoreCase("Active") || currentStatus.equals("1")) {
                    newStatus = "Inactive";
                }

                String sql = "UPDATE Home SET status = ? WHERE home_id = ?";
                ptm = conn.prepareStatement(sql);
                ptm.setString(1, newStatus);
                ptm.setInt(2, homeId);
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
