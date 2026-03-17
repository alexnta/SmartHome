package com.smarthome.dto;

public class DashboardDTO {

    private int totalRooms;
    private int totalDevices;
    private int activeDevices;
    private int openAlerts;   

    public DashboardDTO() {
    }

    public DashboardDTO(int totalRooms, int totalDevices, int activeDevices, int openAlerts) {
        this.totalRooms = totalRooms;
        this.totalDevices = totalDevices;
        this.activeDevices = activeDevices;
        this.openAlerts = openAlerts;
    }

    public int getTotalRooms() {
        return totalRooms;
    }

    public void setTotalRooms(int totalRooms) {
        this.totalRooms = totalRooms;
    }

    public int getTotalDevices() {
        return totalDevices;
    }

    public void setTotalDevices(int totalDevices) {
        this.totalDevices = totalDevices;
    }

    public int getActiveDevices() {
        return activeDevices;
    }

    public void setActiveDevices(int activeDevices) {
        this.activeDevices = activeDevices;
    }

    public int getOpenAlerts() {
        return openAlerts;
    }

    public void setOpenAlerts(int openAlerts) {
        this.openAlerts = openAlerts;
    }
}
