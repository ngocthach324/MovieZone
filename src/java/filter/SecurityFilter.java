package filter;

import dao.UserDao;
import model.User;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

@WebFilter("/*")
public class SecurityFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String path = req.getRequestURI().substring(req.getContextPath().length());

        // Bỏ qua các file tĩnh để tối ưu hiệu năng
        if (path.startsWith("/assets/") || path.contains(".") && !path.endsWith(".jsp")) {
            chain.doFilter(request, response);
            return;
        }

        if (session != null) {
            User user = (User) session.getAttribute("user");
            
            if (user != null) {
                // Kiểm tra trạng thái mới nhất từ Database
                UserDao userDao = new UserDao();
                User latestUser = userDao.getUserById(user.getId());
                
                if (latestUser != null && !latestUser.isActive()) {
                    // Nếu tài khoản đã bị vô hiệu hóa
                    session.invalidate(); // Hủy phiên làm việc ngay lập tức
                    
                    // Xóa sạch các Cookie ghi nhớ để tránh tự điền thông tin Admin
                    Cookie cEmail = new Cookie("remEmail", "");
                    cEmail.setMaxAge(0);
                    res.addCookie(cEmail);
                    
                    Cookie cPass = new Cookie("remPass", "");
                    cPass.setMaxAge(0);
                    res.addCookie(cPass);
                    
                    Cookie cRem = new Cookie("remMe", "");
                    cRem.setMaxAge(0);
                    res.addCookie(cRem);
                    
                    // Nếu là trang Login thì cho qua để hiện thông báo lỗi, còn lại đẩy về Login
                    if (!path.equals("/login.jsp") && !path.equals("/login")) {
                        res.sendRedirect(req.getContextPath() + "/login.jsp?error=banned&uid=" + user.getId());
                        return;
                    }
                }
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void destroy() {}
}
