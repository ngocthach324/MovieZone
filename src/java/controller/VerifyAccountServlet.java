package controller;

import dao.UserDao;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/verify")
public class VerifyAccountServlet extends HttpServlet {

    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                model.User user = userDao.getUserById(id);
                
                if (user == null) {
                    request.setAttribute("error", "Tài khoản không tồn tại.");
                } else if (user.isVerified()) {
                    request.setAttribute("message", "Tài khoản này đã được xác thực trước đó. Bạn có thể đăng nhập.");
                } else {
                    boolean success = userDao.verifyUser(id);
                    if (success) {
                        request.setAttribute("message", "Xác thực tài khoản thành công! Chào mừng bạn đến với MovieZone.");
                    } else {
                        request.setAttribute("error", "Có lỗi xảy ra trong quá trình xác thực. Vui lòng thử lại sau.");
                    }
                }
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Tham số xác thực không hợp lệ.");
            }
        } else {
            request.setAttribute("error", "Thiếu mã xác thực tài khoản.");
        }
        
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
}
