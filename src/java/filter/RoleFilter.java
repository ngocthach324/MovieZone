package filter;

import java.io.IOException;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebFilter(urlPatterns = {"/admin.jsp", "/profile.jsp"})
public class RoleFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Khởi tạo filter nếu cần
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String requestURI = httpRequest.getRequestURI();
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        // 1. Kiểm tra đăng nhập
        if (user == null) {
            httpResponse.sendRedirect("login.jsp");
            return;
        }

        String role = user.getRole();

        // 2. Phân quyền dựa trên URI
        if (requestURI.contains("admin.jsp")) {
            if ("ADMIN".equalsIgnoreCase(role)) {
                chain.doFilter(request, response);
            } else {
                // User không được vào Admin
                httpResponse.sendRedirect("index.jsp");
            }
        } else if (requestURI.contains("profile.jsp")) {
            if ("USER".equalsIgnoreCase(role)) {
                chain.doFilter(request, response);
            } else if ("ADMIN".equalsIgnoreCase(role)) {
                // Admin không cần vào Profile
                httpResponse.sendRedirect("admin.jsp");
            } else {
                chain.doFilter(request, response);
            }
        } else {
            chain.doFilter(request, response);
        }
    }

    @Override
    public void destroy() {
        // Hủy filter nếu cần
    }
}
