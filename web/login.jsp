<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Nhập - MovieZone</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link rel="stylesheet" href="assets/css/auth.css">
    <style>
        .auth-wrapper {
            display: flex;
            min-height: 100vh;
            background: #050505;
        }

        /* Phần bên trái: Poster Wall - Dùng FIXED để luôn bám sát màn hình */
        .poster-wall-side {
            width: 55%;
            position: fixed;
            left: 0;
            top: 0;
            height: 100vh;
            overflow: hidden;
            background: #000;
            display: none;
            z-index: 1;
        }

        @media (min-width: 1024px) {
            .poster-wall-side { display: flex; }
        }

        .poster-grid {
            display: flex;
            gap: 20px;
            padding: 0 20px;
            width: 100%;
            height: 100%;
            mask-image: linear-gradient(to bottom, transparent 0%, black 15%, black 100%);
            -webkit-mask-image: linear-gradient(to bottom, transparent 0%, black 15%, black 100%);
        }

        .poster-col {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 20px;
            animation: scrollDown 20s linear infinite;
        }

        /* Hiệu ứng so le mạnh hơn */
        .poster-col:nth-child(1) { margin-top: -100px; animation-duration: 22s; }
        .poster-col:nth-child(2) { margin-top: -300px; animation-duration: 27s; }
        .poster-col:nth-child(3) { margin-top: -50px; animation-duration: 25s; }

        .poster-item {
            width: 100%;
            aspect-ratio: 2/3;
            border-radius: 15px;
            background-size: cover;
            background-position: center;
            border: 1px solid rgba(255,255,255,0.1);
            flex-shrink: 0;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        .poster-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(to right, 
                rgba(0,0,0,0.05) 0%, 
                rgba(0,0,0,0.4) 50%, 
                #050505 100%);
            z-index: 2;
            pointer-events: none;
        }

        @keyframes scrollDown {
            0% { transform: translateY(-50%); }
            100% { transform: translateY(0); }
        }

        /* Phần bên phải: Login Side - Đẩy margin để không bị đè lên phần fixed */
        .login-side {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            z-index: 5;
            padding: 5rem 2rem;
            background: #050505;
        }

        @media (min-width: 1024px) {
            .login-side {
                margin-left: 55%;
            }
        }

        /* Card đăng nhập đồng nhất với register.jsp */
        .auth-card {
            background: rgba(20, 20, 20, 0.9);
            border: 1px solid rgba(245, 197, 24, 0.2);
            border-radius: 20px;
            padding: 2.8rem 2.5rem;
            width: 100%;
            max-width: 440px;
            box-shadow: 0 0 100px rgba(245, 197, 24, 0.15);
            animation: cardFadeIn 0.5s ease;
        }

        @keyframes cardFadeIn {
            from { opacity: 0; transform: translateY(24px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .auth-logo-text {
            font-size: 1.6rem;
            font-weight: 800;
            color: var(--accent-gold);
            text-align: center;
            margin-bottom: 2rem;
            letter-spacing: 0.1em;
            text-transform: uppercase;
        }

        .social-login {
            display: flex;
            width: 100%;
        }

        .social-btn {
            width: 100%;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            padding: 0.8rem;
            color: var(--text-primary);
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .social-btn:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }

        .btn-auth, .btn-submit {
            width: 100%;
            background: var(--accent-gold);
            color: #000;
            border: none;
            border-radius: 12px;
            padding: 0.9rem;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
            text-transform: none;
        }

        .btn-auth:hover, .btn-submit:hover {
            background: #ffdb4d;
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(245, 197, 24, 0.4);
        }

        .auth-heading {
            font-size: 1.6rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 0.3rem;
        }

        .auth-subheading {
            color: var(--text-secondary);
            font-size: 0.9rem;
            margin-bottom: 2rem;
        }

        /* Link chuyển đổi và Quay lại trang chủ giống Register */
        .auth-switch-link {
            text-align: center;
            font-size: 0.88rem;
            color: var(--text-secondary);
            margin-top: 1.5rem;
        }

        .auth-switch-link a {
            color: var(--accent-gold);
            font-weight: 700;
            text-decoration: none;
            transition: all 0.3s ease;
            text-shadow: 0 0 10px rgba(245, 197, 24, 0.2);
        }

        .auth-switch-link a:hover { 
            color: #ffdb4d;
            text-shadow: 0 0 15px rgba(245, 197, 24, 0.5);
        }

        .back-home {
            display: block;
            text-align: center;
            margin-top: 1.8rem;
            font-size: 0.85rem;
            color: var(--text-secondary);
            text-decoration: none;
        }

        .back-home span {
            color: var(--accent-gold);
            font-weight: 600;
            display: inline-block;
            transition: transform 0.3s ease, text-shadow 0.3s ease;
        }

        .back-home:hover span {
            transform: translateX(4px) scale(1.12);
            text-shadow: 0 0 12px rgba(245, 197, 24, 0.8), 0 0 24px rgba(245, 197, 24, 0.4);
        }

        .auth-divider {
            display: flex;
            align-items: center;
            gap: 1rem;
            color: var(--text-secondary);
            font-size: 0.8rem;
            margin: 1.5rem 0;
        }

        .auth-divider::before, .auth-divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: rgba(255,255,255,0.08);
        }
    </style>
</head>
<body class="dark-theme">

    <div class="auth-wrapper">
        <!-- BÊN TRÁI: POSTER WALL -->
        <div class="poster-wall-side">
            <div class="poster-grid">
                <% 
                    // Tự động lấy danh sách tất cả ảnh trong thư mục posters
                    String path = application.getRealPath("/assets/posters");
                    java.io.File folder = new java.io.File(path);
                    String[] myPosters = folder.list(new java.io.FilenameFilter() {
                        @Override
                        public boolean accept(java.io.File dir, String name) {
                            String lower = name.toLowerCase();
                            return lower.endsWith(".webp") || lower.endsWith(".jpg") || lower.endsWith(".png") || lower.endsWith(".jpeg");
                        }
                    });
                    
                    if (myPosters == null || myPosters.length == 0) {
                        // Fallback nếu không tìm thấy ảnh
                        myPosters = new String[]{"placeholder.jpg"};
                    }
                    
                    for(int col=0; col<3; col++) { 
                %>
                <div class="poster-col">
                    <% for(int i=0; i<20; i++) { 
                        String posterFile = myPosters[(i + col * 5) % myPosters.length];
                    %>
                    <div class="poster-item" style="background-image: url('assets/posters/<%= posterFile %>');"></div>
                    <% } %>
                    <!-- Loop duplication for infinite scroll -->
                    <% for(int i=0; i<20; i++) { 
                        String posterFile = myPosters[(i + col * 5) % myPosters.length];
                    %>
                    <div class="poster-item" style="background-image: url('assets/posters/<%= posterFile %>');"></div>
                    <% } %>
                </div>
                <% } %>
            </div>
            <div class="poster-overlay"></div>
        </div>

        <!-- BÊN PHẢI: LOGIN FORM -->
        <div class="login-side">
            <div class="auth-card">
                <div class="auth-logo-text">MovieZone</div>

                <h2 class="auth-heading">ĐĂNG NHẬP</h2>
                <p class="auth-subheading">Chào mừng trở lại, MovieZoner!</p>

                <%
                    String error = (String) request.getAttribute("error");
                    String message = (String) request.getAttribute("message");
                    if (error == null) error = request.getParameter("error");
                    
                    if ("banned".equals(error)) {
                        error = "Tài khoản của bạn đã bị vô hiệu hóa. Vui lòng liên hệ quản trị viên để biết thêm chi tiết.";
                    }
                    
                    if (error != null && !error.isEmpty()) {
                %>
                    <div class="alert alert-error" style="background: rgba(255, 71, 87, 0.1); color: #ff4757; padding: 12px; border-radius: 8px; margin-bottom: 20px; font-size: 0.9rem; border: 1px solid rgba(255, 71, 87, 0.2);">
                        <%= error %>
                    </div>
                <% } %>

                <% if (message != null && !message.isEmpty()) { %>
                    <div class="alert alert-success" style="background: rgba(46, 213, 115, 0.1); color: #2ed573; padding: 12px; border-radius: 8px; margin-bottom: 20px; font-size: 0.9rem; border: 1px solid rgba(46, 213, 115, 0.2);">
                        <%= message %>
                    </div>
                <% } %>

                <%
                    // Lấy thông tin từ Cookie nếu có
                    String remEmail = "";
                    String remPass = "";
                    String remMe = "";
                    Cookie[] cookies = request.getCookies();
                    if (cookies != null) {
                        for (Cookie c : cookies) {
                            if (c.getName().equals("remEmail")) remEmail = c.getValue();
                            if (c.getName().equals("remPass")) remPass = c.getValue();
                            if (c.getName().equals("remMe")) remMe = c.getValue();
                        }
                    }
                %>

                <form action="login" method="post">
                    <div class="form-group">
                        <label for="loginEmail">Email</label>
                        <input type="text" id="loginEmail" name="email" required
                               placeholder="user@example.com" autocomplete="email"
                               value="<%= remEmail %>">
                    </div>
                    <div class="form-group">
                        <label for="loginPassword">Mật khẩu</label>
                        <input type="password" id="loginPassword" name="password" required
                               placeholder="••••••••" autocomplete="current-password"
                               value="<%= remPass %>">
                    </div>
                    <div class="form-options">
                        <label class="remember-me">
                            <input type="checkbox" name="remember" <%= remMe.equals("true") ? "checked" : "" %>> Ghi nhớ tôi
                        </label>
                        <a href="#" class="forgot-password">Quên mật khẩu?</a>
                    </div>
                    <button type="submit" class="btn-submit">Xác nhận đăng nhập</button>
                </form>

                <p class="auth-switch-link">Chưa có tài khoản? <a href="register.jsp">Đăng ký ngay</a></p>

                <div class="auth-divider">hoặc</div>
                <div class="social-login">
                    <button type="button" class="social-btn google-btn">
                        <img src="https://www.gstatic.com/images/branding/product/1x/gsa_512dp.png" alt="Google" style="width: 18px; margin-right: 10px; vertical-align: middle;">
                        Tiếp tục với Google
                    </button>
                </div>

                <a href="index.jsp" class="back-home">← Quay về <span>Trang chủ</span></a>
            </div>
        </div>
    </div>

    <script>
        function handleLogin(event) {
            event.preventDefault();
            const email = document.getElementById('loginEmail').value.trim();
            const password = document.getElementById('loginPassword').value;
            if (!email || password.length < 6) {
                showAlert('Vui lòng kiểm tra thông tin đăng nhập!', 'error');
                return;
            }
            const btn = event.target.querySelector('button[type="submit"]');
            btn.disabled = true;
            btn.textContent = 'Đang xử lý...';
            setTimeout(() => {
                localStorage.setItem('isLoggedIn', 'true');
                localStorage.setItem('userName', email);
                showAlert('Đăng nhập thành công! Đang chuyển hướng...', 'success');
                setTimeout(() => { window.location.href = 'index.jsp'; }, 1000);
            }, 1500);
        }

        function showAlert(message, type) {
            document.querySelectorAll('.alert').forEach(a => a.remove());
            const alertDiv = document.createElement('div');
            alertDiv.className = `alert alert-${type}`;
            alertDiv.textContent = message;
            document.querySelector('.auth-card').insertBefore(alertDiv, document.querySelector('form'));
            setTimeout(() => alertDiv.remove(), 4000);
        }

        // Tự động xóa tham số error trên URL sau khi trang đã load xong
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            const error = urlParams.get('error');
            const uid = urlParams.get('uid');

            if (error === 'banned' && uid) {
                // Kết nối WebSocket để chờ lệnh mở khóa
                var wsProtocol = window.location.protocol === 'https:' ? 'wss://' : 'ws://';
                var wsUrl = wsProtocol + window.location.host + '<%= request.getContextPath() %>/status-ws';
                var socket = new WebSocket(wsUrl);

                socket.onopen = function() {
                    socket.send("ID:" + uid);
                    console.log("Monitoring unban status for UID: " + uid);
                };

                socket.onmessage = function(event) {
                    if (event.data === "UNBAN_NOW") {
                        const alert = document.querySelector('.alert-error');
                        if (alert) {
                            // Chuyển từ màu đỏ sang màu xanh lá
                            alert.style.transition = 'all 0.5s ease';
                            alert.style.background = 'rgba(46, 213, 115, 0.1)';
                            alert.style.color = '#2ed573';
                            alert.style.borderColor = 'rgba(46, 213, 115, 0.2)';
                            alert.innerHTML = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" style="margin-right:8px; vertical-align:middle;"><polyline points="20 6 9 17 4 12"></polyline></svg> Tài khoản của bạn đã được mở khóa. Bạn có thể đăng nhập ngay bây giờ.';
                        }
                        // Làm sạch URL
                        window.history.replaceState({}, document.title, window.location.pathname);
                        socket.close();
                    }
                };
            } else if (window.location.search.includes('error=')) {
                // Nếu là các lỗi khác thì xóa tham số ngay
                const newUrl = window.location.pathname;
                window.history.replaceState({}, document.title, newUrl);
            }
        };
    </script>
</body>
</html>
