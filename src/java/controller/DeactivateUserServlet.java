package controller;

import dao.UserDao;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/deactivateUser")
public class DeactivateUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User admin = (User) session.getAttribute("user");
        
        // Kiểm tra quyền Admin
        if (admin == null || !"ADMIN".equalsIgnoreCase(admin.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int userId = Integer.parseInt(request.getParameter("id"));
            boolean active = Boolean.parseBoolean(request.getParameter("active"));
            
            UserDao userDao = new UserDao();
            boolean success = userDao.updateUserActiveStatus(userId, active);
            
            System.out.println("DEBUG: Admin ID " + admin.getId() + " is attempting to set User ID " + userId + " active status to " + active);
            System.out.println("DEBUG: Update success: " + success);

            if (success) {
                // Nếu khóa người dùng, gửi lệnh đá ngay lập tức qua WebSocket
                if (!active) {
                    try {
                        websocket.StatusWebSocket.sendKickCommand(userId);
                    } catch (Exception wsEx) {
                        System.err.println("WebSocket Kick failed: " + wsEx.getMessage());
                    }
                } else {
                    // Nếu mở khóa, gửi lệnh gỡ bỏ thông báo lỗi ở trang Login
                    try {
                        websocket.StatusWebSocket.sendUnbanCommand(userId);
                    } catch (Exception wsEx) {
                        System.err.println("WebSocket Unban signal failed: " + wsEx.getMessage());
                    }
                }

                // Nếu khóa chính mình thì Logout
                if (admin.getId() == userId && !active) {
                    System.out.println("DEBUG: Admin deactivated themselves. Redirecting to logout.");
                    response.sendRedirect("logout");
                    return;
                }
            }
            
            // Quay lại trang quản trị và mở sẵn tab người dùng
            response.sendRedirect("admin.jsp?tab=users");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin.jsp?tab=users&error=invalid_id");
        }
    }
}
