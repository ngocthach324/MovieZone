package controller;

import dao.UserDao;
import model.User;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/uploadAvatar")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class UploadAvatarServlet extends HttpServlet {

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

        try {
            Part filePart = request.getPart("avatarFile");
            if (filePart == null || filePart.getSize() == 0) {
                session.setAttribute("error", "Vui lòng chọn một file ảnh.");
                response.sendRedirect("profile.jsp");
                return;
            }

            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String extension = "";
            int i = fileName.lastIndexOf('.');
            if (i > 0) {
                extension = fileName.substring(i);
            }

            // Tạo tên file duy nhất theo ID user
            String newFileName = "avatar_" + user.getId() + extension;
            
            // Đường dẫn lưu file trong thư mục web của app
            String uploadPath = getServletContext().getRealPath("/") + "assets" + File.separator + "images" + File.separator + "avatars";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            String filePath = uploadPath + File.separator + newFileName;
            filePart.write(filePath);

            // Đường dẫn tương đối để lưu vào DB và hiển thị trên web
            String dbPath = "assets/images/avatars/" + newFileName;
            
            boolean success = userDao.updateAvatar(user.getId(), dbPath);
            if (success) {
                user.setAvatar(dbPath);
                session.setAttribute("user", user);
                session.setAttribute("message", "Cập nhật ảnh đại diện thành công!");
            } else {
                session.setAttribute("error", "Lỗi cập nhật database.");
            }

        } catch (Exception e) {
            session.setAttribute("error", "Lỗi upload: " + e.getMessage());
            e.printStackTrace();
        }

        response.sendRedirect("profile.jsp");
    }
}
