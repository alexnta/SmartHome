package com.smarthome.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtils {
    
    // Cấu hình thông tin kết nối Database
    // LƯU Ý: Hãy thay đổi USER và PASSWORD cho đúng với SQL Server trên máy bạn
    private static final String URL = "jdbc:sqlserver://localhost:1433;databaseName=SmartHomeDB;encrypt=true;trustServerCertificate=true;";
    private static final String USER = "sa";
    private static final String PASSWORD = "12345";

    /**
     * Hàm này trả về một Connection (đường ống) nối tới SQL Server
     */
    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        Connection conn = null;
        
        // 1. Nạp JDBC Driver vào bộ nhớ
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        
        // 2. Mở kết nối
        conn = DriverManager.getConnection(URL, USER, PASSWORD);
        
        return conn;
    }

    /**
     * Hàm main dùng để test độc lập xem Java đã "nhìn thấy" SQL Server chưa
     */
    public static void main(String[] args) {
        try {
            System.out.println("Đang tiến hành kết nối...");
            Connection conn = DBUtils.getConnection();
            
            if (conn != null) {
                System.out.println("Kết nối Database SmartHomeDB THÀNH CÔNG!");
                // Test xong thì đóng lại cho an toàn
                conn.close();
            }
        } catch (Exception e) {
            System.out.println("KẾT NỐI THẤT BẠI. Chi tiết lỗi:");
            e.printStackTrace();
        }
    }
}