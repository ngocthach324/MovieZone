<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đăng Ký - MovieZone</title>
            <link rel="stylesheet" href="assets/css/style.css">
            <style>
                .auth-wrapper {
                    display: flex;
                    min-height: 100vh;
                    background: #050505;
                }

                /* Phần bên trái: Poster Wall - Dùng FIXED giống Login */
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
                    .poster-wall-side {
                        display: flex;
                    }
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

                .poster-col:nth-child(1) {
                    margin-top: -100px;
                    animation-duration: 22s;
                }

                .poster-col:nth-child(2) {
                    margin-top: -300px;
                    animation-duration: 27s;
                }

                .poster-col:nth-child(3) {
                    margin-top: -50px;
                    animation-duration: 25s;
                }

                .poster-item {
                    width: 100%;
                    aspect-ratio: 2/3;
                    border-radius: 15px;
                    background-size: cover;
                    background-position: center;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    flex-shrink: 0;
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
                }

                .poster-overlay {
                    position: absolute;
                    inset: 0;
                    background: linear-gradient(to right,
                            rgba(0, 0, 0, 0.05) 0%,
                            rgba(0, 0, 0, 0.4) 50%,
                            #050505 100%);
                    z-index: 2;
                    pointer-events: none;
                }

                @keyframes scrollDown {
                    0% {
                        transform: translateY(-50%);
                    }

                    100% {
                        transform: translateY(0);
                    }
                }

                /* Phần bên phải: Register Side */
                .register-side {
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
                    .register-side {
                        margin-left: 55%;
                    }
                }

                .auth-card {
                    background: rgba(20, 20, 20, 0.9);
                    border: 1px solid rgba(245, 197, 24, 0.2);
                    border-radius: 20px;
                    padding: 2.5rem;
                    width: 100%;
                    max-width: 500px;
                    /* Rộng hơn một chút cho layout grid */
                    box-shadow: 0 0 100px rgba(245, 197, 24, 0.15);
                    animation: cardFadeIn 0.5s ease;
                }

                @keyframes cardFadeIn {
                    from {
                        opacity: 0;
                        transform: translateY(24px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .auth-logo-text {
                    font-size: 1.6rem;
                    font-weight: 800;
                    color: var(--accent-gold);
                    text-align: center;
                    margin-bottom: 1.2rem;
                    letter-spacing: 0.1em;
                    text-transform: uppercase;
                }

                .auth-heading {
                    font-size: 2.2rem;
                    font-weight: 800;
                    color: var(--text-primary);
                    margin-bottom: 0.5rem;
                    letter-spacing: -0.02em;
                    text-transform: uppercase;
                    /* Thêm hiệu ứng phát sáng vàng */
                    text-shadow: 0 0 20px rgba(245, 197, 24, 0.3), 0 0 40px rgba(245, 197, 24, 0.1);
                }

                .auth-subheading {
                    color: var(--text-secondary);
                    font-size: 1rem;
                    margin-bottom: 2.5rem;
                }

                /* Đưa form về dạng 1 cột từ trên xuống giống login */
                .form-grid {
                    display: flex;
                    flex-direction: column;
                    gap: 1.2rem;
                }

                .form-group label {
                    display: block;
                    color: var(--text-secondary);
                    font-size: 0.75rem;
                    margin-bottom: 0.6rem;
                    font-weight: 700;
                    text-transform: uppercase;
                    /* Viết hoa nhãn */
                    letter-spacing: 0.05em;
                }

                .form-control {
                    width: 100%;
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 12px;
                    padding: 0.8rem 1rem;
                    color: var(--text-primary);
                    font-size: 0.9rem;
                    transition: all 0.3s ease;
                }

                .form-control:focus {
                    outline: none;
                    border-color: var(--accent-gold);
                    background: rgba(245, 197, 24, 0.05);
                    box-shadow: 0 0 15px rgba(245, 197, 24, 0.1);
                }

                .btn-auth {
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
                    margin-top: 1.5rem;
                    text-transform: none;
                }

                .btn-auth:hover {
                    background: #ffdb4d;
                    transform: translateY(-2px);
                    box-shadow: 0 5px 20px rgba(245, 197, 24, 0.4);
                }

                .auth-divider {
                    display: flex;
                    align-items: center;
                    text-align: center;
                    margin: 1.5rem 0;
                    color: var(--text-secondary);
                    font-size: 0.8rem;
                }

                .auth-divider::before,
                .auth-divider::after {
                    content: '';
                    flex: 1;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                }

                .auth-divider:not(:empty)::before {
                    margin-right: 1rem;
                }

                .auth-divider:not(:empty)::after {
                    margin-left: 1rem;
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

                .auth-switch-link {
                    text-align: center;
                    font-size: 0.88rem;
                    color: var(--text-secondary);
                    margin-top: 1.5rem;
                }

                .auth-switch-link a {
                    color: var(--accent-gold);
                    font-weight: 700;
                    /* Làm đậm hơn để nổi bật */
                    text-decoration: none;
                    transition: all 0.3s ease;
                    text-shadow: 0 0 10px rgba(245, 197, 24, 0.2);
                }

                .auth-switch-link a:hover {
                    color: #ffdb4d;
                    /* Sáng hơn khi hover */
                    text-shadow: 0 0 15px rgba(245, 197, 24, 0.5);
                }

                .back-home {
                    display: block;
                    text-align: center;
                    margin-top: 1.5rem;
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

                .alert {
                    padding: 0.75rem 1rem;
                    border-radius: 8px;
                    font-size: 0.88rem;
                    margin-bottom: 1rem;
                }

                .alert-error {
                    background: rgba(220, 50, 50, 0.12);
                    border: 1px solid rgba(220, 50, 50, 0.3);
                    color: #ff7070;
                }
            </style>
        </head>

        <body class="dark-theme">

            <div class="auth-wrapper">
                <!-- Phần bên trái: Poster Wall Side -->
                <div class="poster-wall-side">
                    <div class="poster-overlay"></div>
                    <div class="poster-grid">
                        <% 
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
                                myPosters = new String[]{"placeholder.jpg"};
                            }
                            
                            for(int col=0; col<3; col++) { 
                        %>
                            <div class="poster-col">
                                <% for(int i=0; i<20; i++) { 
                                    String posterFile = myPosters[(i + col * 5) % myPosters.length];
                                %>
                                    <div class="poster-item"
                                        style="background-image: url('assets/posters/<%= posterFile %>');">
                                    </div>
                                    <% } %>
                                        <!-- Loop duplication for infinite scroll -->
                                <% for(int i=0; i<20; i++) { 
                                    String posterFile = myPosters[(i + col * 5) % myPosters.length];
                                %>
                                            <div class="poster-item"
                                                style="background-image: url('assets/posters/<%= posterFile %>');">
                                            </div>
                                            <% } %>
                            </div>
                            <% } %>
                    </div>
                </div>

                <!-- Phần bên phải: Register Side -->
                <div class="register-side">
                    <div class="auth-card">
                        <div class="auth-logo-text">MovieZone</div>
                        <h1 class="auth-heading">Tạo tài khoản</h1>
                        <p class="auth-subheading">Tham gia cộng đồng yêu phim</p>

                        <% if (request.getAttribute("error") !=null) { %>
                            <div class="alert alert-error">
                                <%= request.getAttribute("error") %>
                            </div>
                            <% } %>

                                <form action="register" method="post">
                                    <div class="form-grid">
                                        <div class="form-group full-width">
                                            <label>Họ và tên</label>
                                            <input type="text" name="username" class="form-control"
                                                placeholder="Nguyễn Văn A" required>
                                        </div>

                                        <div class="form-group">
                                            <label>Email</label>
                                            <input type="email" name="email" class="form-control"
                                                placeholder="example@mail.com" required>
                                        </div>

                                        <div class="form-group">
                                            <label>Mật khẩu</label>
                                            <input type="password" name="password" class="form-control"
                                                placeholder="••••••••" required>
                                        </div>

                                        <div class="form-group">
                                            <label>Xác nhận mật khẩu</label>
                                            <input type="password" name="repassword" class="form-control"
                                                placeholder="••••••••" required>
                                        </div>
                                    </div>

                                    <button type="submit" class="btn-auth">Đăng Ký Ngay</button>

                                    <div class="auth-divider">hoặc</div>
                                    <div class="social-login">
                                        <button type="button" class="social-btn google-btn">
                                            <img src="https://www.gstatic.com/images/branding/product/1x/gsa_512dp.png"
                                                alt="Google"
                                                style="width: 18px; margin-right: 10px; vertical-align: middle;">
                                            Tiếp tục với Google
                                        </button>
                                    </div>

                                    <div class="auth-switch-link">
                                        Đã có tài khoản? <a href="login.jsp">Đăng nhập ngay</a>
                                    </div>

                                    <a href="index.jsp" class="back-home">← Quay về <span>Trang chủ</span></a>
                                </form>
                    </div>
                </div>
            </div>

        </body>

    </html>