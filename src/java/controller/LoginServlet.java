package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.User;
import service.UserService;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");

        User user = userService.login(email, password);

        if (user != null) {
            // Xử lý Cookie "Ghi nhớ mật khẩu"
            Cookie cEmail = new Cookie("remEmail", email);
            Cookie cPass = new Cookie("remPass", password);
            Cookie cRem = new Cookie("remMe", "true");
            
            if (remember != null && remember.equals("on")) {
                // Lưu trong 30 ngày
                cEmail.setMaxAge(30 * 24 * 60 * 60);
                cPass.setMaxAge(30 * 24 * 60 * 60);
                cRem.setMaxAge(30 * 24 * 60 * 60);
            } else {
                // Xóa cookie nếu không tích chọn
                cEmail.setMaxAge(0);
                cPass.setMaxAge(0);
                cRem.setMaxAge(0);
            }
            response.addCookie(cEmail);
            response.addCookie(cPass);
            response.addCookie(cRem);

            // 0. Kiểm tra tài khoản có bị vô hiệu hóa không
            if (!user.isActive()) {
                request.setAttribute("error", "Tài khoản của bạn đã bị vô hiệu hóa bởi quản trị viên.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            // 1. Kiểm tra xem đã xác thực Email chưa
            if (!user.isVerified()) {
                request.setAttribute("error", "Tài khoản chưa được xác thực. Vui lòng kiểm tra email.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            // 2. Kiểm tra xác thực 2 lớp (OTP)
            if (user.is2faEnabled()) {
                // Tạo mã OTP (6 số)
                String otp = String.format("%06d", new java.util.Random().nextInt(999999));
                
                // Lưu OTP vào database (hết hạn trong 5 phút)
                dao.UserDao userDao = new dao.UserDao();
                userDao.updateOTP(user.getId(), otp, 5);
                
                // Gửi OTP qua Email
                service.EmailService emailService = new service.EmailService();
                emailService.sendOTPEmail(user.getEmail(), otp);
                
                // Lưu user tạm thời vào session (nhưng chưa cho phép truy cập full)
                HttpSession session = request.getSession();
                session.setAttribute("pendingUser", user);
                
                // Chuyển hướng đến trang nhập OTP
                response.sendRedirect("verify-otp.jsp");
            } else {
                // Nếu không bật 2FA, đăng nhập trực tiếp
                HttpSession session = request.getSession();
                
                // Cập nhật trạng thái Online
                new dao.UserDao().updateUserStatus(user.getId(), "Online");
                user.setStatus("Online");
                
                session.setAttribute("user", user);
                
                if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect("admin.jsp");
                } else {
                    response.sendRedirect("profile.jsp");
                }
            }

        } else {
            request.setAttribute("error", "Sai email hoặc mật khẩu");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}