<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="dao.UserDao" %>
<%@ page import="java.util.List" %>
<%
    User adminUser = (User) session.getAttribute("user");
    if (adminUser == null || !"ADMIN".equalsIgnoreCase(adminUser.getRole())) {
        response.sendRedirect("index.jsp");
        return;
    }
    UserDao userDao = new UserDao();
    List<User> userList = userDao.getAllUsers();
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản trị hệ thống - MovieZone</title>
    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Styles -->
    <link rel="stylesheet" href="assets/css/style.css">
    <link rel="stylesheet" href="assets/css/admin.css">
</head>
<body class="dark-theme">

    <jsp:include page="header.jsp" />

    <main class="admin-page">
        <div class="admin-container">
            <div class="admin-layout">
                <!-- Sidebar -->
                <aside class="admin-sidebar">
                    <div class="sidebar-header">
                        <div class="admin-avatar-section">
                            <div class="avatar-wrapper">
                                <% String adminAvatar = adminUser.getAvatar();
                                   if (adminAvatar == null || adminAvatar.trim().isEmpty()) adminAvatar = "assets/images/avatar-default.png"; %>
                                <img src="<%= adminAvatar %>" alt="Admin Avatar" class="admin-main-avatar" id="adminSidebarAvatar" onerror="this.src='assets/images/avatar-default.png'">
                                <div class="avatar-camera-btn" onclick="document.getElementById('adminAvatarInput').click()" title="Đổi ảnh đại diện">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><path d="M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z"></path><circle cx="12" cy="13" r="4"></circle></svg>
                                </div>
                                <!-- Hidden Upload Form -->
                                <form id="adminAvatarForm" action="uploadAvatar" method="POST" enctype="multipart/form-data" style="display: none;">
                                    <input type="file" id="adminAvatarInput" name="avatarFile" accept="image/*" onchange="this.form.submit()">
                                    <input type="hidden" name="from" value="admin">
                                </form>
                            </div>
                            <h3 class="admin-display-name" title="<%= adminUser.getUsername() %>"><%= adminUser.getUsername() %></h3>
                        </div>

                        <div class="admin-badge-lg" style="margin-top: 15px; margin-bottom: 0;">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                            QUẢN TRỊ VIÊN
                        </div>
                    </div>
                    
                    <div class="sidebar-divider"></div>
                    
                    <nav class="sidebar-nav">
                        <button class="admin-tab-btn active" onclick="switchSection('dashboard', this)">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                            Tổng quan
                        </button>
                        <button class="admin-tab-btn" onclick="switchSection('users', this)">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
                            Người dùng
                        </button>
                        <button class="admin-tab-btn" onclick="switchSection('movies', this)">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="20" rx="2.18" ry="2.18"></rect><line x1="7" y1="2" x2="7" y2="22"></line><line x1="17" y1="2" x2="17" y2="22"></line><line x1="2" y1="12" x2="22" y2="12"></line></svg>
                            Kho phim
                        </button>
                        <button class="admin-tab-btn" onclick="switchSection('revenue', this)">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="1" x2="12" y2="23"></line><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path></svg>
                            Doanh thu
                        </button>
                        <button class="admin-tab-btn" onclick="switchSection('profile', this)">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                            Thông tin cá nhân
                        </button>
                    </nav>

                    <button class="admin-tab-btn" style="margin-top: auto; color: #ff4757;" onclick="location.href='logout'">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
                        Đăng xuất
                    </button>
                </aside>

                <!-- Main Content -->
                <div class="admin-main">
                    <div id="dynamicAlertContainer"></div>

                    <!-- Section: Dashboard -->
                    <section id="dashboard" class="admin-section active">
                        <div class="stats-grid">
                            <div class="stat-card">
                                <div class="stat-info">
                                    <h4>Người dùng</h4>
                                    <% 
                                        int activeUserCount = 0;
                                        if (userList != null) {
                                            for (User u : userList) {
                                                if (u.isActive()) activeUserCount++;
                                            }
                                        }
                                    %>
                                    <span class="stat-value"><%= activeUserCount %></span>
                                    <div class="stat-trend" style="color: #2ed573;">
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline><polyline points="17 6 23 6 23 12"></polyline></svg>
                                        +12%
                                    </div>
                                </div>
                                <div class="stat-icon-wrap">
                                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle></svg>
                                </div>
                            </div>
                            <div class="stat-card">
                                <div class="stat-info">
                                    <h4>Phim & Series</h4>
                                    <span class="stat-value">452</span>
                                    <div class="stat-trend" style="color: var(--accent-gold);">
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline><polyline points="17 6 23 6 23 12"></polyline></svg>
                                        8 mới
                                    </div>
                                </div>
                                <div class="stat-icon-wrap">
                                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="2" width="20" height="20" rx="2.18" ry="2.18"></rect><line x1="7" y1="2" x2="7" y2="22"></line></svg>
                                </div>
                            </div>
                            <div class="stat-card">
                                <div class="stat-info">
                                    <h4>Doanh thu</h4>
                                    <span class="stat-value">42.5M</span>
                                    <div class="stat-trend" style="color: #2ed573;">
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline><polyline points="17 6 23 6 23 12"></polyline></svg>
                                        +24%
                                    </div>
                                </div>
                                <div class="stat-icon-wrap">
                                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="1" x2="12" y2="23"></line><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path></svg>
                                </div>
                            </div>
                        </div>

                        <div class="admin-card" style="margin-top: 30px;">
                            <div class="card-header">
                                <h2>Hoạt động gần đây</h2>
                            </div>
                            <div class="table-wrap">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Thành viên</th>
                                            <th>Hoạt động</th>
                                            <th>Thời gian</th>
                                            <th>Trạng thái</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <div class="user-cell">
                                                    <img src="assets/images/avatar-default.png" alt="">
                                                    <strong>Nguyen Van A</strong>
                                                </div>
                                            </td>
                                            <td>Nâng cấp Premium (Gói năm)</td>
                                            <td>2 giờ trước</td>
                                            <td><span class="admin-badge badge-gold">Thành công</span></td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <div class="user-cell">
                                                    <img src="assets/images/avatar-default.png" alt="">
                                                    <strong>Tran Thi B</strong>
                                                </div>
                                            </td>
                                            <td>Đăng ký tài khoản mới</td>
                                            <td>5 giờ trước</td>
                                            <td><span class="admin-badge badge-gray">Free</span></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </section>

                    <!-- Section: Users -->
                    <section id="users" class="admin-section">
                        <div class="admin-card" style="max-width: 1150px;"> <!-- Nới rộng để hiển thị tốt hơn -->
                            <div class="card-header">
                                <h2>Quản lý người dùng</h2>
                                <div class="header-filters">
                                    <select id="roleFilter" class="admin-select" onchange="filterUsersByRole(this.value)">
                                        <option value="ALL">Tất cả vai trò</option>
                                        <option value="USER">Người dùng</option>
                                        <option value="ADMIN">Quản trị viên</option>
                                    </select>
                                </div>
                            </div>
                            <div class="table-wrap">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Tài khoản</th>
                                            <th>Email</th>
                                            <th>Vai trò</th>
                                            <th>Ngày tạo</th>
                                            <th>Trạng thái</th>
                                            <th>Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (User u : userList) { %>
                                        <tr data-role="<%= u.getRole() %>" style="<%= u.isActive() ? "" : "opacity: 0.5;" %>">
                                            <td>
                                                <div class="user-cell">
                                                    <% String uAvatar = u.getAvatar();
                                                       if (uAvatar == null || uAvatar.trim().isEmpty()) uAvatar = "assets/images/avatar-default.png"; %>
                                                    <img src="<%= uAvatar %>" alt="" onerror="this.src='assets/images/avatar-default.png'">
                                                    <div class="user-info-text">
                                                        <strong><%= u.getUsername() %></strong>
                                                        <span class="user-id">ID: #<%= u.getId() %></span>
                                                    </div>
                                                </div>
                                            </td>
                                            <td><%= u.getEmail() %></td>
                                            <td>
                                                <% if ("ADMIN".equalsIgnoreCase(u.getRole())) { %>
                                                    <span class="admin-badge badge-red" style="white-space: nowrap;">Quản trị</span>
                                                <% } else { %>
                                                    <span class="admin-badge badge-gray" style="white-space: nowrap;">Người dùng</span>
                                                <% } %>
                                            </td>
                                            <td><%= u.getCreatedAt() != null && u.getCreatedAt().length() >= 10 ? u.getCreatedAt().substring(0, 10) : u.getCreatedAt() %></td>
                                            <td id="status-container-<%= u.getId() %>">
                                                <% if ("Online".equalsIgnoreCase(u.getStatus())) { %>
                                                    <span class="admin-badge" style="background: rgba(46, 213, 115, 0.1); color: #2ed573; border: 1px solid rgba(46, 213, 115, 0.2); white-space: nowrap; animation: pulse-green 2s infinite;">
                                                        <span style="display: inline-block; width: 6px; height: 6px; background: #2ed573; border-radius: 50%; margin-right: 5px;"></span>
                                                        Online
                                                    </span>
                                                <% } else { %>
                                                    <span class="admin-badge" style="background: rgba(255, 255, 255, 0.05); color: #747d8c; border: 1px solid rgba(255, 255, 255, 0.1); white-space: nowrap;">
                                                        Offline
                                                    </span>
                                                <% } %>
                                            </td>
                                            <td>
                                                <div style="display: flex; gap: 8px; justify-content: center;">
                                                    <% if (!"ADMIN".equalsIgnoreCase(u.getRole())) { %>
                                                        <button class="btn-circle" title="Xem chi tiết" style="color: var(--accent-gold);" 
                                                                data-user-info='{
                                                                    "username": "<%= u.getUsername().replace("\"", "\\\"").replace("'", "&#39;") %>",
                                                                    "email": "<%= u.getEmail().replace("\"", "\\\"").replace("'", "&#39;") %>",
                                                                    "role": "<%= u.getRole() %>",
                                                                    "plan": "<%= u.getPlan() %>",
                                                                    "createdAt": "<%= u.getCreatedAt() %>",
                                                                    "gender": "<%= u.getGender() %>",
                                                                    "avatar": "<%= u.getAvatar() %>",
                                                                    "status": "<%= u.getStatus() %>",
                                                                    "bio": "<%= u.getBio().replace("\"", "\\\"").replace("'", "&#39;").replace("\n", "\\n").replace("\r", "") %>",
                                                                    "isVerified": <%= u.isVerified() %>,
                                                                    "isActive": <%= u.isActive() %>
                                                                }'
                                                                onclick="showUserDetails(JSON.parse(this.getAttribute('data-user-info')))">
                                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                                                        </button>
                                                    <% } %>
                                                    <button class="btn-circle" title="<%= u.isActive() ? "Vô hiệu hóa" : "Kích hoạt" %>" 
                                                            onclick="if(confirm('Bạn có chắc chắn muốn <%= u.isActive() ? "vô hiệu hóa" : "kích hoạt" %> người dùng này?')) location.href='deactivateUser?id=<%= u.getId() %>&active=<%= !u.isActive() %>&tab=users'"
                                                            style="color: <%= u.isActive() ? "#ff4757" : "#2ed573" %>; border-color: <%= u.isActive() ? "rgba(255,71,87,0.2)" : "rgba(46, 213, 115, 0.2)" %>;">
                                                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                                            <% if(u.isActive()) { %>
                                                                <circle cx="12" cy="12" r="10"></circle><line x1="4.93" y1="4.93" x2="19.07" y2="19.07"></line>
                                                            <% } else { %>
                                                                <polyline points="20 6 9 17 4 12"></polyline>
                                                            <% } %>
                                                        </svg>
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>

                            <!-- Pagination Controls -->
                            <div class="admin-pagination">
                                <button class="pagination-btn" id="prevUserPage" onclick="changeUserPage(-1)">
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="15 18 9 12 15 6"></polyline></svg>
                                </button>
                                <div class="page-info">
                                    <span id="currentUserPage">1</span> / <span id="totalUserPages">1</span>
                                </div>
                                <button class="pagination-btn" id="nextUserPage" onclick="changeUserPage(1)">
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="9 18 15 12 9 6"></polyline></svg>
                                </button>
                            </div>
                        </div>
                    </section>

                    <!-- Section: Movies -->
                    <section id="movies" class="admin-section">
                        <div class="admin-card">
                            <div class="card-header">
                                <h2>Quản lý phim</h2>
                                <button class="btn-glass-gold" onclick="alert('Tính năng đang được cập nhật!')">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                                    Thêm phim mới
                                </button>
                            </div>
                            <div class="table-wrap">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Phim</th>
                                            <th>Loại phim</th>
                                            <th>Yêu cầu</th>
                                            <th>Ngày tạo</th>
                                            <th>Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <div class="user-cell">
                                                    <strong>Oppenheimer</strong>
                                                </div>
                                            </td>
                                            <td>Phim lẻ</td>
                                            <td><span class="admin-badge badge-gold">Premium</span></td>
                                            <td>28/04/2024</td>
                                            <td>
                                                <div style="display: flex; gap: 8px; justify-content: center;">
                                                    <button class="btn-circle" title="Sửa"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4L18.5 2.5z"></path></svg></button>
                                                    <button class="btn-circle" title="Xóa" style="color: #ff4757;"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path></svg></button>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </section>

                    <!-- Section: Revenue (Lịch sử giao dịch) -->
                    <section id="revenue" class="admin-section">
                        <div class="admin-card">
                            <div class="card-header">
                                <h2>Lịch sử giao dịch VIP</h2>
                                <div class="header-filters">
                                    <button class="btn-glass-gold" onclick="showToast('Đang xuất báo cáo...', 'info')">
                                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path><polyline points="7 10 12 15 17 10"></polyline><line x1="12" y1="15" x2="12" y2="3"></line></svg>
                                        Xuất báo cáo
                                    </button>
                                </div>
                            </div>
                            <div class="table-wrap">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Người dùng</th>
                                            <th>Loại gói</th>
                                            <th>Thời hạn</th>
                                            <th>Ngày tạo</th>
                                            <th>Trạng thái</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <div class="user-cell">
                                                    <img src="assets/images/avatar-default.png" alt="">
                                                    <strong>nguyenvana</strong>
                                                </div>
                                            </td>
                                            <td>Premium (Năm)</td>
                                            <td>365 ngày</td>
                                            <td>28/04/2024</td>
                                            <td><span class="admin-badge badge-gold">Thành công</span></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </section>

                    <!-- Section: Profile (Thông tin cá nhân) -->
                    <section id="profile" class="admin-section">
                        <div class="admin-card">
                            <div class="card-header">
                                <h2>Thông tin cá nhân quản trị</h2>
                            </div>
                            
                            <div class="profile-info-grid">
                                <div class="info-item">
                                    <div class="info-label">
                                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                                        Họ và tên
                                    </div>
                                    <div class="info-value"><%= (adminUser.getUsername() != null) ? adminUser.getUsername() : "N/A" %></div>
                                </div>

                                <div class="info-item">
                                    <div class="info-label">
                                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"></circle><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>
                                        Giới tính
                                    </div>
                                    <div class="info-value"><%= (adminUser.getGender() != null && !adminUser.getGender().isEmpty()) ? adminUser.getGender() : "Chưa cập nhật" %></div>
                                </div>

                                <div class="info-item">
                                    <div class="info-label">
                                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                                        Email liên hệ
                                    </div>
                                    <div class="info-value"><%= adminUser.getEmail() %></div>
                                </div>

                                <div class="info-item">
                                    <div class="info-label">
                                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
                                        Ngày tham gia
                                    </div>
                                    <div class="info-value"><%= (adminUser.getCreatedAt() != null && adminUser.getCreatedAt().length() >= 10) ? adminUser.getCreatedAt().substring(0, 10) : (adminUser.getCreatedAt() != null ? adminUser.getCreatedAt() : "N/A") %></div>
                                </div>
                            </div>
                        </div>
                    </section>
                </div>
            </div>
        </div>
    </main>

    <!-- Modal: User Details -->
    <div id="userDetailModal" class="modal-overlay">
        <div class="modal-content">
            <div class="modal-header">
                <h2>
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                    Chi tiết người dùng
                </h2>
                <button class="modal-close" onclick="closeModal('userDetailModal')">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
                </button>
            </div>
            <div class="modal-body">
                <div class="detail-header">
                    <div class="detail-avatar-wrap">
                        <img id="detailAvatar" src="assets/images/avatar-default.png" alt="" class="detail-avatar" onerror="this.src='assets/images/avatar-default.png'">
                    </div>
                    <div class="detail-user-main">
                        <h3 id="detailUsername">Username</h3>
                        <div id="detailEmail" class="detail-email">email@example.com</div>
                        <div class="detail-badges" id="detailBadges">
                            <!-- Badges injected by JS -->
                        </div>
                    </div>
                </div>

                <div class="detail-grid">
                    <div class="detail-item">
                        <div class="detail-label">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                            Vai trò
                        </div>
                        <div class="detail-value" id="detailRole">USER</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                            Gói dịch vụ
                        </div>
                        <div class="detail-value" id="detailPlan">FREE</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
                            Ngày tham gia
                        </div>
                        <div class="detail-value" id="detailJoinDate">01/01/2024</div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"></circle><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>
                            Giới tính
                        </div>
                        <div class="detail-value" id="detailGender">Chưa cập nhật</div>
                    </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="assets/js/script.js"></script>
    <script>
        function switchSection(sectionId, btn) {
            // Remove active from all tabs & sections
            document.querySelectorAll('.admin-tab-btn').forEach(b => b.classList.remove('active'));
            document.querySelectorAll('.admin-section').forEach(s => s.classList.remove('active'));

            // Set active
            btn.classList.add('active');
            const target = document.getElementById(sectionId);
            if (target) {
                target.classList.add('active');
            }
            
            // Subtle scroll top
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        function openModal(id) {
            const modal = document.getElementById(id);
            modal.style.display = 'flex';
            document.body.style.overflow = 'hidden';
        }

        function closeModal(id) {
            const modal = document.getElementById(id);
            modal.style.display = 'none';
            document.body.style.overflow = 'auto';
        }

        function showUserDetails(user) {
            document.getElementById('detailUsername').innerText = user.username;
            document.getElementById('detailEmail').innerText = user.email;
            document.getElementById('detailRole').innerText = user.role === 'ADMIN' ? 'Quản trị viên' : 'Người dùng';
            document.getElementById('detailPlan').innerText = user.plan || 'FREE';
            document.getElementById('detailJoinDate').innerText = user.createdAt ? user.createdAt.substring(0, 10) : 'N/A';
            document.getElementById('detailGender').innerText = user.gender || 'Chưa cập nhật';
            
            const avatarImg = document.getElementById('detailAvatar');
            avatarImg.src = user.avatar && user.avatar.trim() !== '' ? user.avatar : 'assets/images/avatar-default.png';

            const badgeContainer = document.getElementById('detailBadges');
            badgeContainer.innerHTML = '';

            // Plan Badge
            const planBadge = document.createElement('span');
            planBadge.className = `admin-badge \${user.plan === 'PREMIUM' ? 'badge-gold' : 'badge-gray'}`;
            planBadge.innerText = user.plan || 'FREE';
            badgeContainer.appendChild(planBadge);

            // Status Badge
            const statusBadge = document.createElement('span');
            statusBadge.className = 'admin-badge';
            if (user.status === 'Online') {
                statusBadge.style.cssText = 'background: rgba(46, 213, 115, 0.15); color: #2ed573; border: 1px solid rgba(46, 213, 115, 0.25);';
                statusBadge.innerHTML = '<span style="display: inline-block; width: 8px; height: 8px; background: #2ed573; border-radius: 50%; margin-right: 8px; box-shadow: 0 0 10px #2ed573;"></span> Online';
            } else {
                statusBadge.className += ' badge-gray';
                statusBadge.innerText = 'Offline';
            }
            badgeContainer.appendChild(statusBadge);

            // Verified Badge
            if (user.isVerified) {
                const verifiedBadge = document.createElement('span');
                verifiedBadge.className = 'admin-badge';
                verifiedBadge.style.cssText = 'background: rgba(0, 184, 148, 0.1); color: #00b894; border: 1px solid rgba(0, 184, 148, 0.2);';
                verifiedBadge.innerText = 'Đã xác thực';
                badgeContainer.appendChild(verifiedBadge);
            }

            openModal('userDetailModal');
        }

        function showToast(message, type) {
            const container = document.getElementById('dynamicAlertContainer');
            const toast = document.createElement('div');
            
            toast.style.cssText = `
                background: rgba(245, 197, 24, 0.1);
                color: var(--accent-gold);
                padding: 1rem 1.5rem;
                border-radius: 16px;
                border: 1px solid rgba(245, 197, 24, 0.2);
                margin-bottom: 25px;
                display: flex;
                align-items: center;
                gap: 12px;
                animation: toastIn 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                backdrop-filter: blur(10px);
            `;
            
            toast.innerHTML = `
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                <span style="font-weight: 600;">\${message}</span>
            `;
            
            container.innerHTML = '';
            container.appendChild(toast);
            
            setTimeout(() => {
                toast.style.opacity = '0';
                toast.style.transform = 'translateY(-20px)';
                toast.style.transition = 'all 0.5s ease';
                setTimeout(() => toast.remove(), 500);
            }, 4000);
        }

        let currentUserPage = 1;
        const usersPerPage = 6;

        function updateUsersPagination() {
            const rows = Array.from(document.querySelectorAll('#users tbody tr'));
            const visibleRows = rows.filter(row => row.style.display !== 'none');
            const totalPages = Math.ceil(visibleRows.length / usersPerPage);
            
            document.getElementById('totalUserPages').innerText = totalPages || 1;
            
            // Đảm bảo trang hiện tại không vượt quá tổng số trang sau khi lọc
            if (currentUserPage > totalPages && totalPages > 0) {
                currentUserPage = totalPages;
            } else if (totalPages === 0) {
                currentUserPage = 1;
            }
            
            document.getElementById('currentUserPage').innerText = currentUserPage;

            // Hiển thị/Ẩn hàng dựa trên trang hiện tại
            visibleRows.forEach((row, index) => {
                const start = (currentUserPage - 1) * usersPerPage;
                const end = start + usersPerPage;
                if (index >= start && index < end) {
                    row.classList.remove('hidden-row');
                } else {
                    row.classList.add('hidden-row');
                }
            });

            // Vô hiệu hóa/Kích hoạt nút
            document.getElementById('prevUserPage').disabled = currentUserPage === 1;
            document.getElementById('nextUserPage').disabled = currentUserPage === totalPages || totalPages === 0;
            
            // CSS cho nút khi disabled
            document.getElementById('prevUserPage').style.opacity = currentUserPage === 1 ? '0.3' : '1';
            document.getElementById('nextUserPage').style.opacity = (currentUserPage === totalPages || totalPages === 0) ? '0.3' : '1';
            document.getElementById('prevUserPage').style.cursor = currentUserPage === 1 ? 'default' : 'pointer';
            document.getElementById('nextUserPage').style.cursor = (currentUserPage === totalPages || totalPages === 0) ? 'default' : 'pointer';
        }

        function changeUserPage(delta) {
            currentUserPage += delta;
            updateUsersPagination();
        }

        function sortUsersByIdAsc() {
            const tbody = document.querySelector('#users tbody');
            const rows = Array.from(tbody.querySelectorAll('tr'));
            
            rows.sort((a, b) => {
                const idA = parseInt(a.querySelector('.user-id').textContent.replace('ID: #', '').trim());
                const idB = parseInt(b.querySelector('.user-id').textContent.replace('ID: #', '').trim());
                return idA - idB;
            });
            
            // Re-append rows in sorted order
            rows.forEach(row => tbody.appendChild(row));
        }

        function filterUsersByRole(role) {
            const rows = document.querySelectorAll('#users tbody tr');
            rows.forEach(row => {
                if (role === 'ALL' || row.getAttribute('data-role') === role) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
            // Sắp xếp lại sau khi lọc nếu cần (ở đây là ID tăng dần)
            sortUsersByIdAsc();
            // Reset về trang 1 khi lọc
            currentUserPage = 1;
            updateUsersPagination();
        }

        // Click outside to close modal
        window.onclick = function(e) {
            if (e.target.classList.contains('modal-overlay')) {
                closeModal(e.target.id);
            }
        }

        // Add keyframe for toast
        const style = document.createElement('style');
        style.innerHTML = `@keyframes toastIn { from { transform: translateY(-30px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }`;
        document.head.appendChild(style);

        // Auto activate tab from URL
        document.addEventListener('DOMContentLoaded', function() {
            const urlParams = new URLSearchParams(window.location.search);
            const tab = urlParams.get('tab');
            if (tab) {
                const tabBtn = document.querySelector(`.admin-tab-btn[onclick*="'\${tab}'"]`);
                if (tabBtn) {
                    tabBtn.click();
                }
            }
            // Sắp xếp ID tăng dần
            sortUsersByIdAsc();
            // Khởi tạo phân trang người dùng
            updateUsersPagination();
        });

        // Hàm cập nhật trạng thái Online/Offline thời gian thực
        function updateUserStatusUI(userId, status) {
            const container = document.getElementById('status-container-' + userId);
            if (!container) return;

            if (status === 'Online') {
                container.innerHTML = `
                    <span class="admin-badge" style="background: rgba(46, 213, 115, 0.1); color: #2ed573; border: 1px solid rgba(46, 213, 115, 0.2); white-space: nowrap; animation: pulse-green 2s infinite;">
                        <span style="display: inline-block; width: 6px; height: 6px; background: #2ed573; border-radius: 50%; margin-right: 5px;"></span>
                        Online
                    </span>
                `;
            } else {
                container.innerHTML = `
                    <span class="admin-badge" style="background: rgba(255, 255, 255, 0.05); color: #747d8c; border: 1px solid rgba(255, 255, 255, 0.1); white-space: nowrap;">
                        Offline
                    </span>
                `;
            }
        }
    </script>
</body>
</html>
