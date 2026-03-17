package com.smarthome.dao;

import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

public class DashboardDAO {

    public Map<String, Integer> getSystemStats(int userId, String roleName) throws Exception {
        Map<String, Integer> stats = new HashMap<>();
        String sql = "";

        if ("Admin".equalsIgnoreCase(roleName) || "Technician".equalsIgnoreCase(roleName)) {
            sql = "SELECT "
                    + "(SELECT COUNT(*) FROM Home) AS activeHomes, "
                    + "(SELECT COUNT(*) FROM Room) AS totalRooms, "
                    + "(SELECT COUNT(*) FROM Device) AS totalDevices, "
                    + "(SELECT COUNT(*) FROM EventLog WHERE CAST(ts AS DATE) = CAST(GETDATE() AS DATE)) AS eventsToday";
        } 
        else {
            sql = "SELECT "
                    + "(SELECT COUNT(*) FROM Home WHERE owner_user_id = ?) AS activeHomes, "
                    + "(SELECT COUNT(*) FROM Room r JOIN Home h ON r.home_id = h.home_id WHERE h.owner_user_id = ?) AS totalRooms, "
                    + "(SELECT COUNT(*) FROM Device d JOIN Room r ON d.room_id = r.room_id JOIN Home h ON r.home_id = h.home_id WHERE h.owner_user_id = ?) AS totalDevices, "
                    + "(SELECT COUNT(*) FROM EventLog e JOIN Device d ON e.device_id = d.device_id JOIN Room r ON d.room_id = r.room_id JOIN Home h ON r.home_id = h.home_id "
                    + " WHERE h.owner_user_id = ? AND CAST(e.ts AS DATE) = CAST(GETDATE() AS DATE)) AS eventsToday";
        }

        try ( Connection conn = com.smarthome.utils.DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {

            if (!"Admin".equalsIgnoreCase(roleName) && !"Technician".equalsIgnoreCase(roleName)) {
                ptm.setInt(1, userId);
                ptm.setInt(2, userId);
                ptm.setInt(3, userId);
                ptm.setInt(4, userId);
            }

            try ( ResultSet rs = ptm.executeQuery()) {
                if (rs.next()) {
                    stats.put("activeHomes", rs.getInt("activeHomes"));
                    stats.put("totalRooms", rs.getInt("totalRooms"));
                    stats.put("totalDevices", rs.getInt("totalDevices"));
                    stats.put("eventsToday", rs.getInt("eventsToday"));
                }
            }
        }
        return stats;
    }
}
