package controller;

import dao.UserDao;
import model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    private UserDao userDao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String username = request.getParameter("username");
        String gender = request.getParameter("gender");
        String bio = request.getParameter("bio");

        if (username != null && !username.trim().isEmpty()) {
            boolean success = userDao.updateProfile(user.getId(), username, gender, bio);
            if (success) {
                // Cập nhật lại session
                user.setUsername(username);
                user.setGender(gender);
                user.setBio(bio);
                session.setAttribute("user", user);
                session.setAttribute("message", "Cập nhật hồ sơ thành công!");
            } else {
                session.setAttribute("error", "Có lỗi xảy ra khi cập nhật hồ sơ.");
            }
        } else {
            session.setAttribute("error", "Tên hiển thị không được để trống.");
        }

        response.sendRedirect("profile.jsp");
    }
}
