<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
    <!DOCTYPE html>
    <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Hồ Sơ Người Dùng - MovieZone</title>
            <link rel="stylesheet" href="assets/css/style.css">
        </head>

        <body class="dark-theme">
            <jsp:include page="header.jsp" />
            <div class="container profile-container">
                <div class="profile-layout">
                    <!-- Sidebar Navigation -->
                    <aside class="profile-sidebar">
                        <div class="sidebar-user">
                            <div class="avatar-wrapper">
                                <img src="<%= user.getAvatar() != null ? user.getAvatar() : "assets/images/avatar-default.png" %>" alt="User Avatar" id="profileAvatar">
                                <button class="btn-change-avatar" onclick="document.getElementById('avatarFileInput').click()" title="Thay đổi ảnh đại diện">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                                        <path
                                            d="M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z" />
                                        <circle cx="12" cy="13" r="4" />
                                    </svg>
                                </button>
                                <!-- Hidden Upload Form -->
                                <form id="avatarUploadForm" action="uploadAvatar" method="POST" enctype="multipart/form-data" style="display: none;">
                                    <input type="file" id="avatarFileInput" name="avatarFile" accept="image/*" onchange="this.form.submit()">
                                </form>
                            </div>
                             <h3>
                                <%= user.getUsername() %>
                            </h3>
                            <div class="user-status-badges">
                                <% if(user.isVerified()) { %>
                                    <span class="status-badge verified" title="Tài khoản đã xác thực">
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                        Xác thực
                                    </span>
                                <% } %>
                                <span class="status-badge plan-<%= user.getPlan().toLowerCase() %>">
                                    <%= user.getPlan().toUpperCase() %>
                                </span>
                            </div>
                            <p class="user-status-text">"<%= user.getBio() %>"</p>
                        </div>

                        <nav class="sidebar-nav">
                            <button class="tab-btn active" onclick="switchTab('personal', this)">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" />
                                    <circle cx="12" cy="7" r="4" />
                                </svg> Thông tin cá nhân
                            </button>
                            <button class="tab-btn" onclick="switchTab('favorites', this)">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <polygon
                                        points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2" />
                                </svg> Phim yêu thích
                            </button>
                            <button class="tab-btn" onclick="switchTab('history', this)">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="2" y="7" width="20" height="15" rx="2" ry="2" />
                                    <polyline points="17 2 12 7 7 2" />
                                </svg> Lịch sử xem
                            </button>
                            <button class="tab-btn" onclick="switchTab('settings', this)">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <circle cx="12" cy="12" r="3" />
                                    <path
                                        d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z" />
                                </svg> Cài đặt tài khoản
                            </button>
                            <button class="tab-btn" onclick="switchTab('security', this)">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="3" y="11" width="18" height="11" rx="2" ry="2" />
                                    <path d="M7 11V7a5 5 0 0 1 10 0v4" />
                                </svg> Bảo mật & mật khẩu
                            </button>
                            <button class="tab-btn" onclick="switchTab('support', this)">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <circle cx="12" cy="12" r="10" />
                                    <path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3" />
                                    <line x1="12" y1="17" x2="12.01" y2="17" />
                                </svg> Hỗ trợ
                            </button>
                        </nav>
                        
                        <button class="btn-logout" onclick="location.href='logout'">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                                <polyline points="16 17 21 12 16 7"></polyline>
                                <line x1="21" y1="12" x2="9" y2="12"></line>
                            </svg>
                            Đăng xuất
                        </button>
                    </aside>

                    <!-- Main Content Area -->
                    <main class="profile-main">
                        <div id="dynamicAlertContainer"></div>
                        <%
                            String message = (String) session.getAttribute("message");
                            String error = (String) session.getAttribute("error");
                            if (message != null) {
                        %>
                            <div class="alert alert-success" style="background: rgba(46, 213, 115, 0.1); color: #2ed573; padding: 1rem; border-radius: 12px; margin-bottom: 20px; border: 1px solid rgba(46, 213, 115, 0.2); display: flex; align-items: center; gap: 10px;">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                <%= message %>
                            </div>
                        <% session.removeAttribute("message"); } %>
                        
                        <% if (error != null) { %>
                            <div class="alert alert-error" style="background: rgba(255, 71, 87, 0.1); color: #ff4757; padding: 1rem; border-radius: 12px; margin-bottom: 20px; border: 1px solid rgba(255, 71, 87, 0.2); display: flex; align-items: center; gap: 10px;">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                                <%= error %>
                            </div>
                        <% session.removeAttribute("error"); } %>
                        
                        <!-- Personal Info Tab (Default) -->
                        <div id="personal-tab" class="tab-content active">
                            <div class="profile-section-header">
                                <h2>Thông tin cá nhân</h2>
                                <p>Quản lý thông tin cá nhân của bạn để bảo mật tài khoản tốt hơn.</p>
                            </div>

                            <div class="info-card-grid">
                                <div class="info-card">
                                    <div class="info-card-content">
                                        <h4>Họ và tên</h4>
                                        <p><%= user.getUsername() %></p>
                                    </div>
                                    <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24"
                                            fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                            stroke-linejoin="round">
                                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" />
                                            <circle cx="12" cy="7" r="4" />
                                        </svg></span>
                                </div>
                                <div class="info-card">
                                    <div class="info-card-content">
                                        <h4>Giới tính</h4>
                                        <p><%= (user.getGender() != null && !user.getGender().isEmpty()) ? user.getGender() : "Chưa biết" %></p>
                                    </div>
                                    <span class="info-card-icon">
                                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                            stroke-linejoin="round">
                                            <circle cx="12" cy="12" r="10" />
                                            <path d="M9 12a3 3 0 1 0 6 0a3 3 0 1 0 -6 0" />
                                            <path d="M12 15v3" />
                                            <path d="M10 18h4" />
                                            <path d="M15 9l3-3" />
                                            <path d="M13 6h5v5" />
                                        </svg>
                                    </span>
                                </div>
                                <div class="info-card">
                                    <div class="info-card-content">
                                        <h4>Ngày tham gia</h4>
                                        <p><%= (user.getCreatedAt() != null && user.getCreatedAt().length() >= 10) ? user.getCreatedAt().substring(0, 10) : (user.getCreatedAt() != null ? user.getCreatedAt() : "N/A") %></p>
                                    </div>
                                    <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24"
                                            fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                            stroke-linejoin="round">
                                            <rect x="3" y="4" width="18" height="18" rx="2" ry="2" />
                                            <line x1="16" y1="2" x2="16" y2="6" />
                                            <line x1="8" y1="2" x2="8" y2="6" />
                                            <line x1="3" y1="10" x2="21" y2="10" />
                                        </svg></span>
                                </div>
                                <div class="info-card">
                                    <div class="info-card-content">
                                        <h4>Ngôn ngữ</h4>
                                        <p>Tiếng Việt (VI) - Vietnamese</p>
                                    </div>
                                    <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24"
                                            fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                            stroke-linejoin="round">
                                            <path d="M5 8l6 6" />
                                            <path d="M4 14l6-6 2-3" />
                                            <path d="M2 5h12" />
                                            <path d="M7 2h1" />
                                            <path d="M22 22l-5-10-5 10" />
                                            <path d="M14 18h6" />
                                        </svg></span>
                                </div>
                                <div class="info-card">
                                    <div class="info-card-content">
                                        <h4>Trạng thái tài khoản</h4>
                                        <p style="color: <%= user.isVerified() ? "#2ed573" : "#ff4757" %>;">
                                            <%= user.isVerified() ? "Đã xác thực" : "Chưa xác thực" %>
                                        </p>
                                    </div>
                                    <span class="info-card-icon">
                                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                                            <% if(user.isVerified()) { %><polyline points="9 11 12 14 15 8"/><% } %>
                                        </svg>
                                    </span>
                                </div>
                                <div class="info-card">
                                    <div class="info-card-content">
                                        <h4>Email</h4>
                                        <p><%= user.getEmail() %></p>
                                    </div>
                                    <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24"
                                            fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                            stroke-linejoin="round">
                                            <path
                                                d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z" />
                                            <polyline points="22,6 12,13 2,6" />
                                        </svg></span>
                                </div>
                                <div class="info-card">
                                    <div class="info-card-content">
                                        <h4>Hạng hội viên</h4>
                                        <p style="color: var(--accent-gold);"><%= user.getPlan() != null ? user.getPlan().toUpperCase() : "FREE" %></p>
                                    </div>
                                    <span class="info-card-icon">
                                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                            stroke-linejoin="round">
                                            <path d="M12 4l1.5 3h3.5l-2.5 2.5 1 3.5-3.5-2-3.5 2 1-3.5-2.5-2.5h3.5z"
                                                transform="scale(0.95) translate(0.5, -2)" />
                                            <path d="M12 4l1.5 3h3.5l-2.5 2.5 1 3.5-3.5-2-3.5 2 1-3.5-2.5-2.5h3.5z"
                                                transform="scale(0.95) translate(-6, 6)" />
                                            <path d="M12 4l1.5 3h3.5l-2.5 2.5 1 3.5-3.5-2-3.5 2 1-3.5-2.5-2.5h3.5z"
                                                transform="scale(0.95) translate(7, 6)" />
                                        </svg>
                                    </span>
                                </div>
                            </div>
                        </div>

                        <!-- Favorites Tab -->
                        <div id="favorites-tab" class="tab-content">
                            <div class="profile-section-header">
                                <h2>Phim yêu thích</h2>
                                <p>Danh sách những bộ phim bạn đã lưu để xem lại sau.</p>
                            </div>
                            <div class="favorite-grid">
                                <% String[] favMovies = {
                                    "The Dark Knight", "Inception", "Interstellar", "The Matrix", 
                                    "Parasite", "Avatar", "Oppenheimer", "The Batman",
                                    "Dune: Part Two", "Spider-Man: Across the Spider-Verse", "Everything Everywhere All At Once", "Top Gun: Maverick"
                                }; 
                                   int itemsPerPage = 8;
                                   for (int i = 0; i < Math.min(favMovies.length, itemsPerPage); i++) { %>
                                    <div class="movie-card">
                                        <div class="movie-poster">
                                            <img src="assets/images/movie-<%= (i % 8) + 1 %>.jpg" alt="<%= favMovies[i] %>">
                                            <button class="fav-star-btn active" onclick="toggleFavorite(this)" title="Bỏ lưu">
                                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m19 21-7-4-7 4V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2v16z"/></svg>
                                            </button>
                                        </div>
                                    </div>
                                <% } %>
                            </div>

                            <div class="pagination-container">
                                <button class="pagination-btn" disabled title="Trang trước">
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="15 18 9 12 15 6"/></svg>
                                </button>
                                <div class="page-info">
                                    <span class="current-page">1</span>
                                </div>
                                <button class="pagination-btn" title="Trang sau">
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"/></svg>
                                </button>
                            </div>
                        </div>

                        <!-- Watch History Tab -->
                        <div id="history-tab" class="tab-content">
                            <div class="profile-section-header">
                                <h2>Lịch sử xem</h2>
                                <p>Theo dõi tiến độ xem phim và xem lại những nội dung gần đây.</p>
                            </div>
                            <div class="info-card-grid">
                                <% String[][] history={ {"The Dark Knight", "Phim" , "25-04-2024" , "100%" , "" },
                                    {"Breaking Bad", "Phim Bộ" , "24-04-2024" , "75%" , "46/62" }, {"Inception", "Phim"
                                    , "23-04-2024" , "100%" , "" }, {"Game of Thrones", "Phim Bộ" , "22-04-2024" , "45%"
                                    , "33/73" }, {"Oppenheimer", "Phim" , "21-04-2024" , "100%" , "" } }; for (String[]
                                    h : history) { %>
                                    <div class="info-card history-card">
                                        <div class="info-card-content">
                                            <h4 style="font-size: 1.2rem; color: #fff; margin-bottom: 5px;">
                                                <%= h[0] %>
                                            </h4>
                                            <p style="font-size: 0.85rem; opacity: 0.7;">
                                                <span><%= h[2] %></span>
                                                <% if(h[1].equals("Phim Bộ") && !h[4].isEmpty()) { %>
                                                    • <span style="color: var(--accent-gold); font-weight: 500;"><%= h[4] %> tập</span>
                                                <% } %>
                                            </p>
                                            <div class="progress-container" style="margin-top: 10px;">
                                                <div class="progress-bar">
                                                    <div class="progress" style="width: <%= h[3] %>"></div>
                                                </div>
                                                <span class="progress-text" style="font-size: 0.8rem;"><%= h[3] %></span>
                                            </div>
                                            <div class="card-actions" style="margin-top: 15px;">
                                                <% if (h[3].equals("100%")) { %>
                                                    <button class="btn-small" onclick="rewatch()">Xem lại</button>
                                                <% } else { %>
                                                    <button class="btn-small" onclick="resume()">Xem tiếp</button>
                                                <% } %>
                                            </div>
                                        </div>
                                    </div>
                                    <% } %>
                            </div>

                            <div class="pagination-container">
                                <button class="pagination-btn" disabled title="Trang trước">
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="15 18 9 12 15 6"/></svg>
                                </button>
                                <div class="page-info">
                                    <span class="current-page">1</span>
                                </div>
                                <button class="pagination-btn" title="Trang sau">
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"/></svg>
                                </button>
                            </div>
                        </div>

                        <!-- Settings Tab -->
                        <div id="settings-tab" class="tab-content">
                            <div class="profile-section-header">
                                <h2>Cài đặt chung</h2>
                                <p>Thay đổi thông tin cá nhân và tùy chỉnh trải nghiệm của bạn.</p>
                            </div>
                            <form id="settingsForm" action="updateProfile" method="POST">
                                <div class="info-card-grid">
                                    <div class="info-card">
                                        <div class="info-card-content" style="width: 100%;">
                                            <h4 style="color: var(--accent-gold); margin-bottom: 8px;">Họ và tên</h4>
                                            <input type="text" name="username" class="profile-card-input" value="<%= user.getUsername() %>" placeholder="Nhập tên của bạn...">
                                        </div>
                                        <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg></span>
                                    </div>
                                    
                                    <div class="info-card">
                                        <div class="info-card-content" style="width: 100%;">
                                            <h4 style="color: var(--accent-gold); margin-bottom: 8px;">Giới tính</h4>
                                            <select name="gender" class="profile-card-input">
                                                <option value="Nam" <%= "Nam".equals(user.getGender()) ? "selected" : "" %>>Nam</option>
                                                <option value="Nữ" <%= "Nữ".equals(user.getGender()) ? "selected" : "" %>>Nữ</option>
                                                <option value="Khác" <%= "Khác".equals(user.getGender()) ? "selected" : "" %>>Khác</option>
                                            </select>
                                        </div>
                                        <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/></svg></span>
                                    </div>

                                    <div class="info-card" style="grid-column: span 2;">
                                        <div class="info-card-content" style="width: 100%;">
                                            <h4 style="color: var(--accent-gold); margin-bottom: 8px;">Dòng trạng thái (Bio)</h4>
                                            <input type="text" name="bio" class="profile-card-input" value="<%= user.getBio().equals("Chào mừng trở lại MovieZoner") ? "" : user.getBio() %>" placeholder="Hãy viết gì đó về bản thân...">
                                        </div>
                                        <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 20h9"/><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"/></svg></span>
                                    </div>

                                    <div class="info-card" style="grid-column: span 2; display: flex; align-items: center; justify-content: space-between;">
                                        <div class="info-card-content">
                                            <h4>Thông báo</h4>
                                            <p style="font-size: 0.9rem; opacity: 0.6; font-weight: normal; margin: 0;">Nhận email thông báo về phim mới và cập nhật hệ thống</p>
                                        </div>
                                        <label class="toggle-switch" style="margin: 0;">
                                            <input type="checkbox" checked>
                                            <span class="slider"></span>
                                        </label>
                                    </div>
                                </div>
                                <div style="margin-top: 30px; text-align: right;">
                                    <button type="submit" class="btn-glass" style="min-width: 200px;">Lưu tất cả thay đổi</button>
                                </div>
                            </form>
                        </div>

                        <!-- Security Tab -->
                        <div id="security-tab" class="tab-content">
                            <div class="profile-section-header">
                                <h2>Bảo mật tài khoản</h2>
                                <p>Bảo vệ tài khoản của bạn bằng mật khẩu mạnh và bảo mật hai lớp.</p>
                            </div>
                            <div class="info-card-grid">
                                <div class="info-card security-card" style="grid-column: span 2; background: linear-gradient(135deg, rgba(245, 197, 24, 0.1), rgba(255, 255, 255, 0.02)); border-color: rgba(245, 197, 24, 0.2);">
                                    <div class="info-card-content" style="width: 100%;">
                                        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                                            <div>
                                                <h4 style="color: var(--accent-gold); font-size: 1.2rem;">Mật khẩu đăng nhập</h4>
                                                <p style="font-size: 0.9rem; opacity: 0.7; font-weight: normal;">Cập nhật mật khẩu định kỳ để bảo mật tốt hơn.</p>
                                            </div>
                                            <button class="btn-glass" onclick="changePassword()">Đổi mật khẩu</button>
                                        </div>
                                        <div style="display: flex; gap: 20px; padding-top: 15px; border-top: 1px solid rgba(255,255,255,0.05);">
                                            <div style="display: flex; align-items: center; gap: 8px; font-size: 0.85rem; color: #2ed573;">
                                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                                                Mật khẩu mạnh
                                            </div>
                                            <div style="display: flex; align-items: center; gap: 8px; font-size: 0.85rem; opacity: 0.5;">
                                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/></svg>
                                                Xác thực 2 lớp: <span id="2faStatusLabel"><%= user.is2faEnabled() ? "Bật" : "Tắt" %></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="info-card security-card">
                                    <div class="info-card-content" style="width: 100%;">
                                        <h4>Bảo mật 2 lớp (OTP)</h4>
                                        <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 10px;">
                                            <p style="font-size: 0.9rem; opacity: 0.7; margin: 0;">Mã OTP qua Email</p>
                                            <label class="toggle-switch" style="margin: 0;">
                                                <input type="checkbox" id="2faToggle" <%= user.is2faEnabled() ? "checked" : "" %> onchange="handleToggle2FA(this.checked)">
                                                <span class="slider"></span>
                                            </label>
                                        </div>
                                    </div>
                                    <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg></span>
                                </div>
                                <div class="info-card security-card">
                                    <div class="info-card-content">
                                        <h4>Thiết bị hiện tại</h4>
                                        <p>Windows - Chrome (Vietnam)</p>
                                        <button class="btn-small" style="margin-top: 10px; color: #ff4757; border-color: rgba(255,71,87,0.2);" onclick="logoutAll()">Đăng xuất tất cả</button>
                                    </div>
                                    <span class="info-card-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="3" width="20" height="14" rx="2" ry="2"/><line x1="8" y1="21" x2="16" y2="21"/><line x1="12" y1="17" x2="12" y2="21"/></svg></span>
                                </div>
                            </div>
                        </div>

                        <!-- Support Tab -->
                        <div id="support-tab" class="tab-content">
                            <div class="profile-section-header">
                                <h2>Hỗ trợ & Liên hệ</h2>
                                <p>Gửi yêu cầu hỗ trợ nếu bạn gặp bất kỳ vấn đề gì hoặc muốn đóng góp ý kiến.</p>
                            </div>
                            <div class="info-card-grid" style="grid-template-columns: 1fr;">
                                <div class="info-card" style="display: block;">
                                    <div class="info-card-content">
                                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                            <div>
                                                <h4 style="color: var(--accent-gold); margin-bottom: 8px;">Chủ đề</h4>
                                                <input type="text" class="profile-card-input" placeholder="Nhập tiêu đề hỗ trợ...">
                                            </div>
                                            <div>
                                                <h4 style="color: var(--accent-gold); margin-bottom: 8px;">Loại vấn đề</h4>
                                                <select class="profile-card-input" style="appearance: none;">
                                                    <option value="account">Vấn đề tài khoản</option>
                                                    <option value="billing">Thanh toán & Gói cước</option>
                                                    <option value="technical">Lỗi kỹ thuật / Phát video</option>
                                                    <option value="feedback">Đóng góp ý kiến</option>
                                                    <option value="other">Vấn đề khác</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div style="margin-top: 20px;">
                                            <h4 style="color: var(--accent-gold); margin-bottom: 8px;">Nội dung chi tiết</h4>
                                            <textarea class="profile-card-input" style="height: 150px; resize: none;" placeholder="Hãy mô tả chi tiết vấn đề bạn đang gặp phải..."></textarea>
                                        </div>
                                        <div style="margin-top: 25px; text-align: right;">
                                            <button class="btn-glass" onclick="submitSupport()">
                                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 8px;">
                                                    <line x1="22" y1="2" x2="11" y2="13"/><polygon points="22 2 15 22 11 13 2 9 22 2"/>
                                                </svg>
                                                Gửi yêu cầu hỗ trợ
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
            <jsp:include page="footer.jsp" />

            <!-- Change Password Modal -->
            <div id="passwordModal" class="auth-modal-overlay">
                <div class="auth-modal glass-card" style="max-width: 450px; border: 1px solid rgba(245, 197, 24, 0.2);">
                    <button class="modal-close" onclick="closePasswordModal()">✕</button>
                    <div class="modal-header" style="text-align: center; margin-bottom: 2rem;">
                        <div style="background: rgba(245, 197, 24, 0.1); width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 1rem; border: 1px solid rgba(245, 197, 24, 0.2);">
                            <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="var(--accent-gold)" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                        </div>
                        <h2 style="font-size: 1.8rem; letter-spacing: 1px;">Đổi mật khẩu</h2>
                        <p style="opacity: 0.6; font-size: 0.9rem;">Vui lòng nhập mật khẩu cũ và mới để cập nhật bảo mật.</p>
                    </div>
                    <form id="passwordForm" onsubmit="event.preventDefault(); submitChangePassword();">
                        <div class="modal-body" style="display: flex; flex-direction: column; gap: 1.5rem;">
                            <div class="input-group">
                                <label style="font-size: 0.85rem; color: var(--accent-gold); margin-bottom: 8px; display: block;">Mật khẩu hiện tại</label>
                                <input type="password" name="oldPassword" style="width: 100%; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); padding: 12px 15px; border-radius: 12px; color: #fff; outline: none; transition: 0.3s;" onfocus="this.style.borderColor='var(--accent-gold)'; this.style.background='rgba(255,255,255,0.08)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'; this.style.background='rgba(255,255,255,0.05)'" placeholder="••••••••" required>
                            </div>
                            <div class="input-group">
                                <label style="font-size: 0.85rem; color: var(--accent-gold); margin-bottom: 8px; display: block;">Mật khẩu mới</label>
                                <input type="password" name="newPassword" style="width: 100%; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); padding: 12px 15px; border-radius: 12px; color: #fff; outline: none; transition: 0.3s;" onfocus="this.style.borderColor='var(--accent-gold)'; this.style.background='rgba(255,255,255,0.08)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'; this.style.background='rgba(255,255,255,0.05)'" placeholder="••••••••" required>
                            </div>
                            <div class="input-group">
                                <label style="font-size: 0.85rem; color: var(--accent-gold); margin-bottom: 8px; display: block;">Xác nhận mật khẩu mới</label>
                                <input type="password" name="confirmPassword" style="width: 100%; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); padding: 12px 15px; border-radius: 12px; color: #fff; outline: none; transition: 0.3s;" onfocus="this.style.borderColor='var(--accent-gold)'; this.style.background='rgba(255,255,255,0.08)'" onblur="this.style.borderColor='rgba(255,255,255,0.1)'; this.style.background='rgba(255,255,255,0.05)'" placeholder="••••••••" required>
                            </div>
                        </div>
                        <div class="modal-footer" style="margin-top: 2.5rem; display: flex; gap: 1rem;">
                            <button type="button" class="btn-glass" style="flex: 1; border-color: rgba(255,255,255,0.1);" onclick="closePasswordModal()">Hủy bỏ</button>
                            <button type="submit" class="btn-glass-gold" style="flex: 2; font-weight: 700;">Cập nhật ngay</button>
                        </div>
                    </form>
                </div>
            </div>

            <script src="assets/js/script.js"></script>
            <script>
                function switchTab(tabName, btn) {
                    document.querySelectorAll('.tab-content').forEach(tab => tab.classList.remove('active'));
                    document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
                    const targetTab = document.getElementById(tabName + '-tab');
                    if (targetTab) targetTab.classList.add('active');
                    if (btn) btn.classList.add('active');
                }

                function toggleFavorite(btn) {
                    btn.classList.toggle('active');
                    btn.title = btn.classList.contains('active') ? 'Bỏ lưu' : 'Lưu phim';
                }

                function resume() { alert('Đang tiếp tục phát...'); }
                function rewatch() { alert('Đang phát lại từ đầu...'); }

                function changePassword() {
                    document.getElementById('passwordModal').classList.add('active');
                }

                function closePasswordModal() {
                    document.getElementById('passwordModal').classList.remove('active');
                    document.getElementById('passwordForm').reset();
                }

                function submitChangePassword() {
                    const form = document.getElementById('passwordForm');
                    const oldPass = form.oldPassword.value;
                    const newPass = form.newPassword.value;
                    const confirmPass = form.confirmPassword.value;

                    if (!oldPass || !newPass || !confirmPass) {
                        showToast('Vui lòng nhập đầy đủ thông tin', 'error');
                        return;
                    }

                    if (newPass !== confirmPass) {
                        showToast('Mật khẩu mới không khớp', 'error');
                        return;
                    }

                    const btn = form.querySelector('.btn-submit');
                    const originalText = btn.innerText;
                    btn.innerText = 'Đang xử lý...';
                    btn.disabled = true;

                    fetch('changePassword', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'oldPassword=' + encodeURIComponent(oldPass) + 
                              '&newPassword=' + encodeURIComponent(newPass) + 
                              '&confirmPassword=' + encodeURIComponent(confirmPass)
                    })
                    .then(response => response.ok ? 'success' : response.text())
                    .then(data => {
                        if (data === 'success') {
                            showToast('Đổi mật khẩu thành công!', 'success');
                            closePasswordModal();
                        } else {
                            showToast(data, 'error');
                        }
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        showToast('Có lỗi xảy ra, vui lòng thử lại sau', 'error');
                    })
                    .finally(() => {
                        btn.innerText = originalText;
                        btn.disabled = false;
                    });
                }

                function handleToggle2FA(isEnabled) {
                    const label = document.getElementById('2faStatusLabel');
                    if (label) label.innerText = isEnabled ? 'Đang bật...' : 'Đang tắt...';
                    
                    fetch('toggle2FA', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'enabled=' + isEnabled
                    })
                    .then(response => {
                        if (response.ok) {
                            if (label) label.innerText = isEnabled ? 'Bật' : 'Tắt';
                            showToast(isEnabled ? 'Đã bật xác thực 2 lớp' : 'Đã tắt xác thực 2 lớp', 'success');
                        } else {
                            throw new Error('Network response was not ok');
                        }
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        document.getElementById('2faToggle').checked = !isEnabled;
                        if (label) label.innerText = !isEnabled ? 'Bật' : 'Tắt';
                        showToast('Có lỗi xảy ra, vui lòng thử lại sau', 'error');
                    });
                }

                function showToast(message, type) {
                    const container = document.getElementById('dynamicAlertContainer');
                    const alertDiv = document.createElement('div');
                    const isSuccess = type === 'success';
                    
                    alertDiv.className = 'alert alert-' + type;
                    alertDiv.style.cssText = 'background: ' + (isSuccess ? 'rgba(46, 213, 115, 0.1)' : 'rgba(255, 71, 87, 0.1)') + '; ' +
                        'color: ' + (isSuccess ? '#2ed573' : '#ff4757') + '; ' +
                        'padding: 1rem; border-radius: 12px; margin-bottom: 20px; border: 1px solid ' + (isSuccess ? 'rgba(46, 213, 115, 0.2)' : 'rgba(255, 71, 87, 0.2)') + '; ' +
                        'display: flex; align-items: center; gap: 10px; animation: alertFadeIn 0.5s ease forwards; overflow: hidden;';
                    
                    const icon = isSuccess ? 
                        '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>' :
                        '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>';
                    
                    alertDiv.innerHTML = icon + ' <span>' + message + '</span>';
                    container.innerHTML = '';
                    container.appendChild(alertDiv);
                    
                    setTimeout(() => {
                        alertDiv.style.transition = 'opacity 0.8s ease, transform 0.8s ease, margin-bottom 0.8s ease, padding 0.8s ease, height 0.8s ease';
                        alertDiv.style.opacity = '0';
                        alertDiv.style.transform = 'translateY(-10px)';
                        alertDiv.style.marginBottom = '0';
                        alertDiv.style.padding = '0';
                        alertDiv.style.height = '0';
                        setTimeout(() => alertDiv.remove(), 800);
                    }, 5000);
                }

                if (!document.getElementById('profile-custom-styles')) {
                    const style = document.createElement('style');
                    style.id = 'profile-custom-styles';
                    style.innerHTML = `
                        @keyframes alertFadeIn { from { transform: translateY(-20px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
                        .profile-card-input {
                            width: 100%;
                            background: rgba(255, 255, 255, 0.05);
                            border: 1px solid rgba(255, 255, 255, 0.1);
                            padding: 12px 15px;
                            border-radius: 12px;
                            color: #fff;
                            font-size: 1.05rem;
                            font-weight: 500;
                            outline: none;
                            transition: all 0.3s ease;
                            margin-top: 5px;
                        }
                        .profile-card-input:focus {
                            border-color: var(--accent-gold);
                            background: rgba(255, 255, 255, 0.08);
                            box-shadow: 0 0 15px rgba(245, 197, 24, 0.1);
                        }
                        .profile-card-input::placeholder {
                            color: rgba(255, 255, 255, 0.3);
                        }
                        select.profile-card-input option {
                            background: #1a1a1a;
                            color: #fff;
                        }
                    `;
                    document.head.appendChild(style);
                }

                function logoutAll() {
                    if (confirm('Bạn có muốn đăng xuất khỏi tất cả các thiết bị khác?')) {
                        alert('Đã đăng xuất khỏi tất cả thiết bị');
                    }
                }

                function submitSupport() {
                    alert('Yêu cầu hỗ trợ của bạn đã được gửi thành công. Chúng tôi sẽ phản hồi sớm nhất có thể!');
                }

                document.addEventListener('DOMContentLoaded', function() {
                    const alerts = document.querySelectorAll('.alert');
                    alerts.forEach(alert => {
                        setTimeout(() => {
                            alert.style.transition = 'opacity 0.8s ease, transform 0.8s ease, margin-bottom 0.8s ease, padding 0.8s ease, height 0.8s ease';
                            alert.style.opacity = '0';
                            alert.style.transform = 'translateY(-10px)';
                            alert.style.marginBottom = '0';
                            alert.style.padding = '0';
                            alert.style.height = '0';
                            alert.style.overflow = 'hidden';
                            setTimeout(() => alert.remove(), 800);
                        }, 5000);
                    });
                });
            </script>
        </body>
    </html>