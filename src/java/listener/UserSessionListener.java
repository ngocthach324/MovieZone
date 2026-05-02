package listener;

import dao.UserDao;
import model.User;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;
import jakarta.servlet.http.HttpSession;

@WebListener
public class UserSessionListener implements HttpSessionListener {

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        // Không cần xử lý khi tạo session
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        HttpSession session = se.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user != null) {
            try {
                // Tự động chuyển sang Offline khi session bị hủy hoặc hết hạn
                UserDao userDao = new UserDao();
                userDao.updateUserStatus(user.getId(), "Offline");
                System.out.println("User ID " + user.getId() + " session destroyed. Status set to Offline.");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
