package com.smarthome.dao;

import com.smarthome.dto.RuleDTO;
import com.smarthome.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class RuleDAO {
    
    public List<RuleDTO> getAllRules(int userId, String roleName) throws Exception {
        List<RuleDTO> list = new ArrayList<>();
        String sql = "SELECT * FROM [Rule]";
        boolean isStaff = "Admin".equalsIgnoreCase(roleName) || "Technician".equalsIgnoreCase(roleName);

        if (!isStaff) {
            sql += " WHERE user_id = ?";
        }

        try ( Connection conn = com.smarthome.utils.DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {

            if (!isStaff) {
                ptm.setInt(1, userId);
            }

            try ( ResultSet rs = ptm.executeQuery()) {
                while (rs.next()) {
                    RuleDTO dto = new RuleDTO();
                    dto.setRuleId(rs.getInt("rule_id"));
                    dto.setRuleName(rs.getString("rule_name"));
                    dto.setConditionJson(rs.getString("condition_json"));
                    dto.setSeverity(rs.getString("severity"));
                    dto.setIsActive(rs.getBoolean("is_active"));
                    list.add(dto);
                }
            }
        }
        return list;
    }

    public boolean insertRule(RuleDTO dto, int creatorId) throws Exception {
        boolean check = false;
        String sql = "INSERT INTO [Rule] (rule_name, trigger_type, condition_json, severity, is_active, user_id) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try ( Connection conn = com.smarthome.utils.DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {
            ptm.setString(1, dto.getRuleName());
            ptm.setString(2, dto.getTriggerType());
            ptm.setString(3, dto.getConditionJson());
            ptm.setString(4, dto.getSeverity());
            ptm.setBoolean(5, dto.isIsActive());
            ptm.setInt(6, creatorId);

            check = ptm.executeUpdate() > 0;
        }
        return check;
    }

    public boolean toggleRuleStatus(int ruleId, boolean status) throws Exception {
        boolean check = false;
        String sql = "UPDATE [Rule] SET is_active = ? WHERE rule_id = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {
            ptm.setBoolean(1, status);
            ptm.setInt(2, ruleId);
            check = ptm.executeUpdate() > 0;
        }
        return check;
    }

    public boolean updateRuleCondition(int ruleId, String newJson) throws Exception {
        boolean check = false;
        String sql = "UPDATE [Rule] SET condition_json = ? WHERE rule_id = ?";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {
            ptm.setString(1, newJson);
            ptm.setInt(2, ruleId);
            check = ptm.executeUpdate() > 0;
        }
        return check;
    }

    public boolean insertRule(RuleDTO dto) throws Exception {
        boolean check = false;
        String sql = "INSERT INTO [Rule] (home_id, rule_name, trigger_type, condition_json, severity, is_active) "
                + "VALUES (?, ?, ?, ?, ?, ?)";
        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ptm = conn.prepareStatement(sql)) {
            if (dto.getHomeId() > 0) {
                ptm.setInt(1, dto.getHomeId());
            } else {
                ptm.setNull(1, java.sql.Types.INTEGER);
            }
            ptm.setNString(2, dto.getRuleName());
            ptm.setString(3, dto.getTriggerType());
            ptm.setString(4, dto.getConditionJson());
            ptm.setString(5, dto.getSeverity());
            ptm.setBoolean(6, dto.isIsActive());
            check = ptm.executeUpdate() > 0;
        }
        return check;
    }
}
