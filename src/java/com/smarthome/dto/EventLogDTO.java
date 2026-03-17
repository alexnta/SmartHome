package com.smarthome.dto;

public class EventLogDTO {

    private int eventId;
    private int deviceId;

    private String deviceName;
    private String roomName;
    private String homeName;

    private String eventType;  
    private String eventValue; 
    private String timestamp;
    private String source;     

    public EventLogDTO() {
    }

    public EventLogDTO(int eventId, int deviceId, String deviceName, String roomName, String homeName, String eventType, String eventValue, String timestamp, String source) {
        this.eventId = eventId;
        this.deviceId = deviceId;
        this.deviceName = deviceName;
        this.roomName = roomName;
        this.homeName = homeName;
        this.eventType = eventType;
        this.eventValue = eventValue;
        this.timestamp = timestamp;
        this.source = source;
    }

    public int getEventId() {
        return eventId;
    }

    public void setEventId(int eventId) {
        this.eventId = eventId;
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

    public String getEventType() {
        return eventType;
    }

    public void setEventType(String eventType) {
        this.eventType = eventType;
    }

    public String getEventValue() {
        return eventValue;
    }

    public void setEventValue(String eventValue) {
        this.eventValue = eventValue;
    }

    public String getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(String timestamp) {
        this.timestamp = timestamp;
    }

    public String getSource() {
        return source;
    }

    public void setSource(String source) {
        this.source = source;
    }
}
