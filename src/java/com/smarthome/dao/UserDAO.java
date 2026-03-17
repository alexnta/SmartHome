package com.smarthome.dao;

import com.smarthome.dto.RoleDTO;
import com.smarthome.dto.UserDTO;
import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    public UserDTO checkLogin(String username, String password) throws SQLException, ClassNotFoundException {
        UserDTO user = null;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT u.user_id, u.username, u.full_name, u.email, r.role_name "
                + "FROM Users u "
                + "JOIN UserRole ur ON u.user_id = ur.user_id "
                + "JOIN Roles r ON ur.role_id = r.role_id "
                + "WHERE u.username = ? AND u.password = ? AND u.status = 1";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setString(1, username);
                ptm.setString(2, password);

                rs = ptm.executeQuery();

                if (rs.next()) {
                    int userId = rs.getInt("user_id");
                    String user_name = rs.getString("username");
                    String fullName = rs.getString("full_name");
                    String email = rs.getString("email");
                    String roleName = rs.getString("role_name");

                    user = new UserDTO(userId, user_name, fullName, email, roleName);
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
        return user;
    }

    public java.util.List<UserDTO> getAllUsers() throws SQLException, ClassNotFoundException {
        java.util.List<UserDTO> list = new java.util.ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT u.user_id, u.username, u.full_name, u.email, u.status, r.role_id, r.role_name "
                + "FROM Users u "
                + "LEFT JOIN UserRole ur ON u.user_id = ur.user_id "
                + "LEFT JOIN Roles r ON ur.role_id = r.role_id "
                + "ORDER BY u.created_at DESC";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                rs = ptm.executeQuery();
                while (rs.next()) {
                    list.add(new UserDTO(
                            rs.getInt("user_id"),
                            rs.getString("username"),
                            rs.getString("full_name"),
                            rs.getString("email"),
                            rs.getString("role_name"),
                            rs.getInt("role_id"),
                            rs.getInt("status")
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

    public java.util.List<RoleDTO> getAllRoles() throws SQLException, ClassNotFoundException {
        java.util.List<RoleDTO> list = new java.util.ArrayList<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        String sql = "SELECT role_id, role_name FROM Roles ORDER BY role_id ASC";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                rs = ptm.executeQuery();
                while (rs.next()) {
                    list.add(new com.smarthome.dto.RoleDTO(rs.getInt("role_id"), rs.getString("role_name")));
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

    public boolean toggleUserStatus(int userId, int currentStatus) throws Exception {
        Connection conn = null;
        PreparedStatement ptm = null;
        boolean check = false;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                int newStatus = (currentStatus == 1) ? 0 : 1;

                String sql = "UPDATE Users SET status = ? WHERE user_id = ?";
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, newStatus);
                ptm.setInt(2, userId);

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

    public boolean addUser(String username, String password, String fullName, String email, int roleId) throws Exception {
        Connection conn = null;
        PreparedStatement ptmUser = null;
        PreparedStatement ptmRole = null;
        ResultSet rs = null;
        boolean check = false;

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                conn.setAutoCommit(false);

                String sqlUser = "INSERT INTO Users (username, password, full_name, email, status) VALUES (?, ?, ?, ?, 1)";

                ptmUser = conn.prepareStatement(sqlUser, java.sql.Statement.RETURN_GENERATED_KEYS);
                ptmUser.setString(1, username);
                ptmUser.setString(2, password);
                ptmUser.setString(3, fullName);
                ptmUser.setString(4, email);

                int row1 = ptmUser.executeUpdate();

                if (row1 > 0) {
                    rs = ptmUser.getGeneratedKeys();
                    if (rs.next()) {
                        int newUserId = rs.getInt(1);

                        String sqlRole = "INSERT INTO UserRole (user_id, role_id) VALUES (?, ?)";
                        ptmRole = conn.prepareStatement(sqlRole);
                        ptmRole.setInt(1, newUserId);
                        ptmRole.setInt(2, roleId);

                        int row2 = ptmRole.executeUpdate();
                        if (row2 > 0) {
                            conn.commit();
                            check = true;
                        } else {
                            conn.rollback();
                        }
                    } else {
                        conn.rollback();
                    }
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
            if (rs != null) {
                rs.close();
            }
            if (ptmRole != null) {
                ptmRole.close();
            }
            if (ptmUser != null) {
                ptmUser.close();
            }
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
        return check;
    }

    public UserDTO getUserById(int userId) throws Exception {
        UserDTO user = null;
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;
        String sql = "SELECT u.user_id, u.username, u.full_name, u.email, u.status, r.role_id, r.role_name "
                + "FROM Users u "
                + "LEFT JOIN UserRole ur ON u.user_id = ur.user_id "
                + "LEFT JOIN Roles r ON ur.role_id = r.role_id "
                + "WHERE u.user_id = ?";
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                ptm.setInt(1, userId);
                rs = ptm.executeQuery();
                if (rs.next()) {
                    user = new UserDTO(
                            rs.getInt("user_id"), rs.getString("username"),
                            rs.getString("full_name"), rs.getString("email"),
                            rs.getString("role_name"), rs.getInt("role_id"), rs.getInt("status")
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
        return user;
    }

    public boolean updateUser(int userId, String fullName, String email, int roleId) throws Exception {
        Connection conn = null;
        PreparedStatement ptmUser = null;
        PreparedStatement ptmDelRole = null;
        PreparedStatement ptmInsRole = null;
        boolean check = false;
        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                conn.setAutoCommit(false); 

                String sqlUser = "UPDATE Users SET full_name = ?, email = ? WHERE user_id = ?";
                ptmUser = conn.prepareStatement(sqlUser);
                ptmUser.setString(1, fullName);
                ptmUser.setString(2, email);
                ptmUser.setInt(3, userId);
                int row1 = ptmUser.executeUpdate();

                String sqlDelRole = "DELETE FROM UserRole WHERE user_id = ?";
                ptmDelRole = conn.prepareStatement(sqlDelRole);
                ptmDelRole.setInt(1, userId);
                ptmDelRole.executeUpdate();

                String sqlInsRole = "INSERT INTO UserRole (user_id, role_id) VALUES (?, ?)";
                ptmInsRole = conn.prepareStatement(sqlInsRole);
                ptmInsRole.setInt(1, userId);
                ptmInsRole.setInt(2, roleId);
                int row2 = ptmInsRole.executeUpdate();

                if (row1 > 0 && row2 > 0) {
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
            if (ptmInsRole != null) {
                ptmInsRole.close();
            }
            if (ptmDelRole != null) {
                ptmDelRole.close();
            }
            if (ptmUser != null) {
                ptmUser.close();
            }
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
        return check;
    }
    
    public java.util.Map<String, Integer> getUserRoleCounts() throws Exception {
        java.util.Map<String, Integer> counts = new java.util.HashMap<>();
        Connection conn = null;
        PreparedStatement ptm = null;
        ResultSet rs = null;

        String sql = "SELECT r.role_name, COUNT(u.user_id) as cnt FROM Users u "
                   + "LEFT JOIN UserRole ur ON u.user_id = ur.user_id "
                   + "LEFT JOIN Roles r ON ur.role_id = r.role_id "
                   + "GROUP BY r.role_name";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                ptm = conn.prepareStatement(sql);
                rs = ptm.executeQuery();
                while (rs.next()) {
                    String role = rs.getString("role_name");
                    counts.put(role != null ? role : "Unassigned", rs.getInt("cnt"));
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
