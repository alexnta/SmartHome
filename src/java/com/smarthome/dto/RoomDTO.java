package com.smarthome.dto;

public class RoomDTO {

    private int roomId;
    private int homeId;
    private String homeName;
    private String name;
    private String floor;  
    private String roomType;
    private String status;  

    public RoomDTO() {
    }

    public RoomDTO(int roomId, int homeId, String homeName, String name, String floor, String roomType, String status) {
        this.roomId = roomId;
        this.homeId = homeId;
        this.homeName = homeName;
        this.name = name;
        this.floor = floor;
        this.roomType = roomType;
        this.status = status;
    }

    public int getRoomId() {
        return roomId;
    }

    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }

    public int getHomeId() {
        return homeId;
    }

    public void setHomeId(int homeId) {
        this.homeId = homeId;
    }

    public String getHomeName() {
        return homeName;
    }

    public void setHomeName(String homeName) {
        this.homeName = homeName;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getFloor() {
        return floor;
    }

    public void setFloor(String floor) {
        this.floor = floor;
    }

    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
