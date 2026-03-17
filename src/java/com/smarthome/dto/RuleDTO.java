package com.smarthome.dto;

public class RuleDTO {

    private int ruleId;
    private int homeId;
    private String ruleName;
    private String triggerType;   
    private String conditionJson; 
    private String severity;    
    private boolean isActive;
    private String createdAt;

    private String homeName;

    public RuleDTO() {
    }

    public RuleDTO(int ruleId, int homeId, String ruleName, String triggerType,
            String conditionJson, String severity, boolean isActive,
            String createdAt, String homeName) {
        this.ruleId = ruleId;
        this.homeId = homeId;
        this.ruleName = ruleName;
        this.triggerType = triggerType;
        this.conditionJson = conditionJson;
        this.severity = severity;
        this.isActive = isActive;
        this.createdAt = createdAt;
        this.homeName = homeName;
    }

    public int getRuleId() {
        return ruleId;
    }

    public void setRuleId(int ruleId) {
        this.ruleId = ruleId;
    }

    public int getHomeId() {
        return homeId;
    }

    public void setHomeId(int homeId) {
        this.homeId = homeId;
    }

    public String getRuleName() {
        return ruleName;
    }

    public void setRuleName(String ruleName) {
        this.ruleName = ruleName;
    }

    public String getTriggerType() {
        return triggerType;
    }

    public void setTriggerType(String triggerType) {
        this.triggerType = triggerType;
    }

    public String getConditionJson() {
        return conditionJson;
    }

    public void setConditionJson(String conditionJson) {
        this.conditionJson = conditionJson;
    }

    public String getSeverity() {
        return severity;
    }

    public void setSeverity(String severity) {
        this.severity = severity;
    }

    public boolean isIsActive() {
        return isActive;
    }

    public void setIsActive(boolean isActive) {
        this.isActive = isActive;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }

    public String getHomeName() {
        return homeName;
    }

    public void setHomeName(String homeName) {
        this.homeName = homeName;
    }
}
