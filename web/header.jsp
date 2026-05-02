<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    String currentURI = request.getRequestURI();
    String pageName = currentURI.substring(currentURI.lastIndexOf("/") + 1);
    User userHeader = (User) session.getAttribute("user");
%>
<!-- Navigation Bar -->
<nav class="navbar" id="navbar">
    <div class="nav-container">
        <div class="logo">
            <a href="index.jsp" style="text-decoration: none; color: inherit;">
                <h1>MovieZone</h1>
            </a>
        </div>
        <ul class="nav-menu">
            <li><a href="index.jsp" class="nav-link <%= (pageName.equals("index.jsp") || pageName.isEmpty()) ? "active" : "" %>">Trang chủ</a></li>
            <li><a href="movies.jsp" class="nav-link <%= pageName.equals("movies.jsp") ? "active" : "" %>">Phim Lẻ</a></li>
            <li><a href="series.jsp" class="nav-link <%= pageName.equals("series.jsp") ? "active" : "" %>">Phim Bộ</a></li>
            <li><a href="cinema.jsp" class="nav-link <%= pageName.equals("cinema.jsp") ? "active" : "" %>">Phim Rạp</a></li>
            <li><a href="premium.jsp" class="nav-link <%= pageName.equals("premium.jsp") ? "active" : "" %>">Nâng cấp VIP</a></li>
        </ul>
        <div class="auth-buttons">
            <button class="search-icon-btn" id="searchToggle" onclick="toggleSearch()" aria-label="Tìm kiếm">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                </svg>
            </button>

            <% if (session.getAttribute("user") != null) { %>
                <div class="nav-user-area">
                    <button class="nav-notification" aria-label="Thông báo">
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>
                            <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
                        </svg>
                    </button>
                    <% if ("ADMIN".equalsIgnoreCase(userHeader.getRole())) { %>
                        <a href="admin.jsp" class="btn-account" style="padding: 0.4rem 1rem; font-size: 0.8rem;">Quản trị</a>
                    <% } else { %>
                        <a href="profile.jsp" class="nav-avatar-link" title="Hồ sơ cá nhân">
                            <img src="<%= (userHeader != null && userHeader.getAvatar() != null) ? userHeader.getAvatar() : "assets/images/avatar-default.png" %>" alt="User" width="38" height="38" style="border-radius: 50%; object-fit: cover; display: block;">
                        </a>
                    <% } %>
                </div>
            <% } else { %>
                <a href="login.jsp" class="btn-account">Tài khoản</a>
            <% } %>
        </div>
    </div>
</nav>

<!-- Search Overlay -->
<div class="search-overlay" id="searchOverlay" onclick="closeSearch()"></div>

<!-- Search Dropdown Panel -->
<div class="search-dropdown" id="searchDropdown">
    <div class="search-dropdown-inner">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="color:rgba(245,197,24,0.6);flex-shrink:0;">
            <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
        </svg>
        <input type="text" id="searchInput" class="search-dropdown-input" placeholder="Tìm kiếm phim..." onkeydown="handleSearch(event)" autocomplete="off">
        <button class="search-close-btn" onclick="toggleSearch()" aria-label="Đóng">✕</button>
    </div>
</div>

<% if (userHeader != null) { %>
<script>
    (function() {
        var wsProtocol = window.location.protocol === 'https:' ? 'wss://' : 'ws://';
        var wsUrl = wsProtocol + window.location.host + '<%= request.getContextPath() %>/status-ws';
        var socket = new WebSocket(wsUrl);

        socket.onopen = function() {
            // Định danh người dùng ngay khi kết nối
            socket.send("ID:<%= userHeader.getId() %>");
            console.log("WebSocket connected and identified.");
        };

        socket.onmessage = function(event) {
            if (event.data === "KICK_OUT") {
                console.warn("Received KICK_OUT command. Logging out...");
                alert("Tài khoản của bạn đã bị vô hiệu hóa bởi quản trị viên.");
                window.location.href = "<%= request.getContextPath() %>/logout";
            } else if (event.data.startsWith("STATUS_UPDATE:")) {
                const parts = event.data.split(':');
                const userId = parts[1];
                const status = parts[2];
                // Nếu hàm này tồn tại (trong trang admin), gọi nó để cập nhật giao diện
                if (typeof updateUserStatusUI === 'function') {
                    updateUserStatusUI(userId, status);
                }
            }
        };

        socket.onclose = function() {
            console.log("WebSocket disconnected.");
        };
        
        // Giữ kết nối (ping) mỗi 30s để tránh timeout
        setInterval(() => {
            if (socket.readyState === WebSocket.OPEN) {
                socket.send("PING");
            }
        }, 30000);
    })();
</script>
<% } %>
