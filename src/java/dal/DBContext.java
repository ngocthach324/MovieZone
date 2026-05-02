package dal;

import java.sql.*;

public class DBContext {

    public static Connection getConnection() {
        try {
            String url = "jdbc:postgresql://db.xvhxlfueuubphcvjzgtn.supabase.co:6543/postgres?sslmode=require";
            String user = "postgres";
            String password = "boicoc25062006";

            Class.forName("org.postgresql.Driver");

            Connection conn = DriverManager.getConnection(url, user, password);

            System.out.println("✅ CONNECT DB SUCCESS");
            return conn;

        } catch (Exception e) {
            System.out.println("❌ DB ERROR CHI TIẾT:");
            e.printStackTrace(); // 👈 BẮT BUỘC PHẢI CÓ
            throw new RuntimeException(e); // 👈 QUAN TRỌNG: không được return null nữa
        }
    }
}
