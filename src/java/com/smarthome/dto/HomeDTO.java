package com.smarthome.dto;

public class HomeDTO {

    private int homeId;
    private String code;      
    private String name;      
    private String addressText;
    private String status;      

    public HomeDTO() {
    }

    public HomeDTO(int homeId, String code, String name, String addressText, String status) {
        this.homeId = homeId;
        this.code = code;
        this.name = name;
        this.addressText = addressText;
        this.status = status;
    }

    public int getHomeId() {
        return homeId;
    }

    public void setHomeId(int homeId) {
        this.homeId = homeId;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAddressText() {
        return addressText;
    }

    public void setAddressText(String addressText) {
        this.addressText = addressText;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
