package com.smarthome.dto;

public class AlertDTO {

    private int alertId;
    private int deviceId;

    private String deviceName;
    private String roomName;
    private String homeName;
    private String alertType; 
    private String message;  
    private String status;   
    private String createdAt;

    public int getAlertId() {
        return alertId;
    }

    public void setAlertId(int alertId) {
        this.alertId = alertId;
    }

    public int getDeviceId() {
        return deviceId;
    }

    public void setDeviceId(int deviceId) {
        this.deviceId = deviceId;
    }

    public String getDeviceName() {
        return deviceName;
    }

    public void setDeviceName(String deviceName) {
        this.deviceName = deviceName;
    }

    public String getRoomName() {
        return roomName;
    }

    public void setRoomName(String roomName) {
        this.roomName = roomName;
    }

    public String getHomeName() {
        return homeName;
    }

    public void setHomeName(String homeName) {
        this.homeName = homeName;
    }

    public String getAlertType() {
        return alertType;
    }

    public void setAlertType(String alertType) {
        this.alertType = alertType;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }

    public AlertDTO(int alertId, int deviceId, String deviceName, String roomName, String homeName, String alertType, String message, String status, String createdAt) {
        this.alertId = alertId;
        this.deviceId = deviceId;
        this.deviceName = deviceName;
        this.roomName = roomName;
        this.homeName = homeName;
        this.alertType = alertType;
        this.message = message;
        this.status = status;
        this.createdAt = createdAt;
    }

    public AlertDTO() {
    }

    
}