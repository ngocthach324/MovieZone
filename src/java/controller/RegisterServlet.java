package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import service.UserService;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username"); // 🔥 FIX NAME
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String repassword = request.getParameter("repassword");

        boolean success = userService.register(username, email, password, repassword);

        if (success) {
            // Gửi email xác thực
            service.EmailService emailService = new service.EmailService();
            dao.UserDao userDao = new dao.UserDao();
            model.User newUser = userDao.getUserByEmail(email);
            
            if (newUser != null) {
                // Tạo link xác thực (Cần đổi domain khi deploy thật)
                String scheme = request.getScheme();             // http
                String serverName = request.getServerName();     // localhost
                int serverPort = request.getServerPort();        // 8080
                String contextPath = request.getContextPath();   // /MovieZone
                
                String verifyLink = scheme + "://" + serverName + ":" + serverPort + contextPath + "/verify?id=" + newUser.getId();
                
                emailService.sendVerificationEmail(email, username, verifyLink);
            }
            
            request.setAttribute("message", "Đăng ký thành công! Vui lòng kiểm tra email để xác thực tài khoản.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("error",
                "Đăng ký thất bại (email đã tồn tại hoặc mật khẩu không khớp)");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}