package dao;

import model.User;
import dal.DBContext;
import java.sql.*;

public class UserDao {

    // =========================
    // LOGIN
    // =========================
    public User login(String email, String password) {
        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapUser(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // =========================
    // GET USER BY EMAIL
    // =========================
    public User getUserByEmail(String email) {
        String sql = "SELECT * FROM users WHERE email = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapUser(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // =========================
    // GET USER BY ID (PROFILE)
    // =========================
    public User getUserById(int id) {
        String sql = "SELECT * FROM users WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapUser(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // =========================
    // INSERT USER (REGISTER)
    // =========================
    public boolean insertUser(String username, String email, String password) {
        String sql = "INSERT INTO users (username, email, password, role, plan) "
                   + "VALUES (?, ?, ?, 'USER', 'FREE')";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, password);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // =========================
    // UPDATE PASSWORD
    // =========================
    public boolean updatePassword(int id, String newPassword) {
        String sql = "UPDATE users SET password = ? WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, newPassword);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // =========================
    // UPDATE PROFILE
    // =========================
    public boolean updateProfile(int id, String username, String gender, String bio) {
        String sql = "UPDATE users SET username = ?, gender = ?, bio = ? WHERE id = ?";
 
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
 
            ps.setString(1, username);
            ps.setString(2, gender);
            ps.setString(3, bio);
            ps.setInt(4, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            System.err.println("Error in updateProfile: " + e.getMessage());
            e.printStackTrace();
        }

        return false;
    }

    // =========================
    // UPDATE USER STATUS (ONLINE/OFFLINE)
    // =========================
    public boolean updateUserStatus(int id, String status) {
        String sql = "UPDATE users SET status = ? WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateUserActiveStatus(int id, boolean isActive) {
        String sql = "UPDATE users SET is_active = ? WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setBoolean(1, isActive);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // =========================
    // UPDATE AVATAR
    // =========================
    public boolean updateAvatar(int id, String avatarPath) {
        String sql = "UPDATE users SET avatar = ? WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, avatarPath);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // =========================
    // VERIFY USER
    // =========================
    public boolean verifyUser(int id) {
        String sql = "UPDATE users SET is_verified = TRUE WHERE id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            System.out.println("DEBUG: Verifying user with ID: " + id);
            ps.setInt(1, id);
            int rowsAffected = ps.executeUpdate();
            System.out.println("DEBUG: Rows affected by verification: " + rowsAffected);
            return rowsAffected > 0;
        } catch (Exception e) {
            System.err.println("DEBUG ERROR in verifyUser: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }

    // =========================
    // UPDATE OTP
    // =========================
    public boolean updateOTP(int id, String otp, int expiryMinutes) {
        // PostgreSQL syntax for adding minutes to current time
        String sql = "UPDATE users SET otp_code = ?, otp_expiry = NOW() + (? || ' minutes')::INTERVAL WHERE id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, otp);
            ps.setInt(2, expiryMinutes);
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // =========================
    // CLEAR OTP
    // =========================
    public boolean clearOTP(int id) {
        String sql = "UPDATE users SET otp_code = NULL, otp_expiry = NULL WHERE id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // =========================
    // TOGGLE 2FA
    // =========================
    public boolean toggle2FA(int id, boolean status) {
        String sql = "UPDATE users SET is_2fa_enabled = ? WHERE id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // =========================
    // GET ALL USERS (FOR ADMIN)
    // =========================
    public java.util.List<User> getAllUsers() {
        java.util.List<User> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY created_at DESC";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User u = mapUser(rs);
                if (u != null) list.add(u);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // =========================
    // MAPPING FUNCTION (QUAN TRỌNG)
    // =========================
    private User mapUser(ResultSet rs) {
        int id = -1;
        try {
            id = rs.getInt("id");
            String username = rs.getString("username");
            String email = rs.getString("email");
            String password = rs.getString("password");
            String role = "USER";
            try { role = rs.getString("role"); } catch (Exception e) {}
            
            String plan = "FREE";
            try { plan = rs.getString("plan"); } catch (Exception e) {}
            
            String createdAt = "N/A";
            try { createdAt = rs.getString("created_at"); } catch (Exception e) {}

            String gender = "Khác";
            try { gender = rs.getString("gender"); } catch (Exception e) {}

            String avatar = null;
            try { avatar = rs.getString("avatar"); } catch (Exception e) {}

            boolean isVerified = false;
            try { isVerified = rs.getBoolean("is_verified"); } catch (Exception e) {}

            boolean is2faEnabled = false;
            try { is2faEnabled = rs.getBoolean("is_2fa_enabled"); } catch (Exception e) {}

            String otpCode = null;
            try { otpCode = rs.getString("otp_code"); } catch (Exception e) {}

            String otpExpiry = null;
            try { otpExpiry = rs.getString("otp_expiry"); } catch (Exception e) {}

            String status = "Offline";
            try { status = rs.getString("status"); } catch (Exception e) {}

            String bio = "";
            try { bio = rs.getString("bio"); } catch (Exception e) {}

            boolean isActive = true;
            try { isActive = rs.getBoolean("is_active"); } catch (Exception e) {}

            return new User(id, username, email, password, role, plan, createdAt, 
                            gender, avatar, isVerified, is2faEnabled, otpCode, 
                            otpExpiry, status, bio, isActive);
        } catch (Exception e) {
            System.err.println("MAP_USER ERROR at ID " + id + ": " + e.getMessage());
            // Trả về một User rỗng thay vì null để không làm sập trang JSP
            return new User(id, "Error", "Error", "", "USER", "FREE", "", "", "", false, false, "", "", "", "", true);
        }
    }
}