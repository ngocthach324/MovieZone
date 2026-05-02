package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session != null) {
            model.User user = (model.User) session.getAttribute("user");
            if (user != null) {
                new dao.UserDao().updateUserStatus(user.getId(), "Offline");
            }
            session.invalidate();
        }
        
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}
