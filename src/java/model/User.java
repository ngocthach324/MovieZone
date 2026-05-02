package model;

public class User {

    private int id;
    private String username;
    private String email;
    private String password;

    private String role;        // USER / ADMIN
    private String plan;        // FREE / PREMIUM
    private String createdAt;   // ngày tham gia
    private String gender;      // Nam / Nữ / Khác
    private String avatar;      // đường dẫn ảnh
    private boolean isVerified; // trạng thái xác thực
    private boolean is2faEnabled; // trạng thái xác thực 2 lớp
    private String otpCode;     // mã OTP
    private String otpExpiry;   // thời gian hết hạn OTP
    private String status;      // Online / Offline
    private String bio;         // dòng trạng thái/tiểu sử
    private boolean isActive;   // trạng thái tài khoản

    public User() {}

    public User(int id, String username, String email, String password,
                String role, String plan, String createdAt, String gender, String avatar,
                boolean isVerified, boolean is2faEnabled, String otpCode, String otpExpiry, 
                String status, String bio, boolean isActive) {
        this.id = id;
        this.username = username;
        this.email = email;
        this.password = password;
        this.role = role;
        this.plan = plan;
        this.createdAt = createdAt;
        this.gender = gender;
        this.avatar = avatar;
        this.isVerified = isVerified;
        this.is2faEnabled = is2faEnabled;
        this.otpCode = otpCode;
        this.otpExpiry = otpExpiry;
        this.status = status;
        this.bio = bio;
        this.isActive = isActive;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getPlan() {
        return plan;
    }

    public void setPlan(String plan) {
        this.plan = plan;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public boolean isVerified() {
        return isVerified;
    }

    public void setVerified(boolean verified) {
        isVerified = verified;
    }

    public boolean is2faEnabled() {
        return is2faEnabled;
    }

    public void setIs2faEnabled(boolean is2faEnabled) {
        this.is2faEnabled = is2faEnabled;
    }

    public String getOtpCode() {
        return otpCode;
    }

    public void setOtpCode(String otpCode) {
        this.otpCode = otpCode;
    }

    public String getOtpExpiry() {
        return otpExpiry;
    }

    public void setOtpExpiry(String otpExpiry) {
        this.otpExpiry = otpExpiry;
    }

    public String getStatus() {
        return (status == null || status.isEmpty()) ? "Offline" : status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getBio() {
        if (bio == null || bio.isEmpty()) {
            return "Chào mừng trở lại MovieZoner";
        }
        return bio;
    }

    public void setBio(String bio) {
        this.bio = bio;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean isActive) {
        this.isActive = isActive;
    }
}