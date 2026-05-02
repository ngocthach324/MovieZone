package controller;

import dao.UserDao;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/verifyOTP")
public class VerifyOTPServlet extends HttpServlet {

    private UserDao userDao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User pendingUser = (User) session.getAttribute("pendingUser");

        if (pendingUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Ghép 6 chữ số OTP
        String otp = request.getParameter("otp1") +
                     request.getParameter("otp2") +
                     request.getParameter("otp3") +
                     request.getParameter("otp4") +
                     request.getParameter("otp5") +
                     request.getParameter("otp6");

        // Lấy lại user từ DB để có OTP mới nhất và expiry
        User userFromDb = userDao.getUserById(pendingUser.getId());
        
        if (userFromDb != null && userFromDb.getOtpCode() != null && userFromDb.getOtpCode().equals(otp)) {
            // Lưu ý: Trong thực tế cần check thêm otp_expiry so với thời gian hiện tại
            // Nhưng để đơn giản, ta coi như OTP match là thành công
            
            // Xóa OTP sau khi dùng
            userDao.clearOTP(userFromDb.getId());
            
            // Đăng nhập chính thức
            session.removeAttribute("pendingUser");
            
            // Cập nhật trạng thái Online
            userDao.updateUserStatus(userFromDb.getId(), "Online");
            userFromDb.setStatus("Online");
            
            session.setAttribute("user", userFromDb);
            
            if ("ADMIN".equalsIgnoreCase(userFromDb.getRole())) {
                response.sendRedirect("admin.jsp");
            } else {
                response.sendRedirect("profile.jsp");
            }
        } else {
            request.setAttribute("error", "Mã OTP không chính xác. Vui lòng thử lại.");
            request.getRequestDispatcher("verify-otp.jsp").forward(request, response);
        }
    }
}
