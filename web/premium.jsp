<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Nâng Cấp VIP - MovieZone</title>
            <link rel="stylesheet" href="assets/css/style.css">
            <style>
                .premium-container {
                    padding: 10rem 2rem 4rem 2rem;
                    max-width: 1200px;
                    margin: 0 auto;
                    text-align: center;
                }

                .premium-header {
                    margin-bottom: 4rem;
                }

                .premium-header h2 {
                    font-size: 2.5rem;
                    color: var(--accent-gold);
                    margin-bottom: 1rem;
                    text-transform: uppercase;
                    letter-spacing: 2px;
                }

                .premium-header p {
                    color: var(--text-secondary);
                    font-size: 1.1rem;
                }

                .pricing-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                    gap: 2.5rem;
                    margin-bottom: 4rem;
                }

                .pricing-card {
                    background: rgba(30, 30, 30, 0.6);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 24px;
                    padding: 3rem 2rem;
                    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                    position: relative;
                    overflow: hidden;
                    display: flex;
                    flex-direction: column;
                }

                .pricing-card:hover {
                    transform: translateY(-15px);
                    border-color: var(--accent-gold);
                    box-shadow: 0 20px 40px rgba(245, 197, 24, 0.15);
                    background: rgba(40, 40, 40, 0.8);
                }

                .pricing-card.popular {
                    border: 2px solid var(--accent-gold);
                    background: rgba(245, 197, 24, 0.05);
                }

                .popular-badge {
                    position: absolute;
                    top: 20px;
                    right: -35px;
                    background: var(--accent-gold);
                    color: #000;
                    padding: 8px 40px;
                    transform: rotate(45deg);
                    font-size: 0.75rem;
                    font-weight: 800;
                    text-transform: uppercase;
                }

                .plan-name {
                    font-size: 1.5rem;
                    font-weight: 700;
                    margin-bottom: 1rem;
                    color: var(--text-primary);
                }

                .plan-price {
                    font-size: 3rem;
                    font-weight: 800;
                    margin-bottom: 2rem;
                    color: var(--text-primary);
                }

                .plan-price span {
                    font-size: 1rem;
                    color: var(--text-secondary);
                    font-weight: 400;
                }

                .plan-features {
                    list-style: none;
                    padding: 0;
                    margin: 0 0 3rem 0;
                    text-align: left;
                    flex-grow: 1;
                }

                .plan-features li {
                    padding: 0.8rem 0;
                    color: var(--text-secondary);
                    display: flex;
                    align-items: center;
                    gap: 12px;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                }

                .plan-features li i {
                    color: var(--accent-gold);
                }

                .btn-upgrade {
                    width: 100%;
                    padding: 1.2rem;
                    border-radius: 12px;
                    border: none;
                    font-weight: 700;
                    font-size: 1rem;
                    cursor: pointer;
                    transition: all 0.3s ease;
                }

                .btn-free {
                    background: rgba(255, 255, 255, 0.1);
                    color: var(--text-primary);
                }

                .btn-vip {
                    background: var(--accent-gold);
                    color: #000;
                }

                .btn-vip:hover {
                    transform: scale(1.05);
                    box-shadow: 0 0 20px rgba(245, 197, 24, 0.4);
                }

                /* Comparison Section */
                .comparison-section {
                    margin-top: 6rem;
                }

                .comparison-section h3 {
                    font-size: 2rem;
                    margin-bottom: 3rem;
                }

                .comparison-table {
                    width: 100%;
                    border-collapse: collapse;
                    background: rgba(20, 20, 20, 0.4);
                    border-radius: 15px;
                    overflow: hidden;
                }

                .comparison-table th,
                .comparison-table td {
                    padding: 1.5rem;
                    text-align: center;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                }

                .comparison-table th {
                    background: rgba(245, 197, 24, 0.1);
                    color: var(--accent-gold);
                    text-transform: uppercase;
                    font-size: 0.9rem;
                }

                .feature-name {
                    text-align: left !important;
                    font-weight: 600;
                }

                .check-icon {
                    color: #4caf50;
                }

                .cross-icon {
                    color: #f44336;
                }
            </style>
        </head>

        <body class="dark-theme">
            <jsp:include page="header.jsp" />

            <div class="premium-container">
                <header class="premium-header">
                    <h2>Nâng Cấp Trải Nghiệm</h2>
                    <p>Chọn gói hội viên phù hợp để tận hưởng kho phim 4K độc quyền không giới hạn.</p>
                </header>

                <div class="pricing-grid">
                    <!-- Free Plan -->
                    <div class="pricing-card">
                        <div class="plan-name">Cơ Bản (Free)</div>
                        <div class="plan-price">0đ<span>/vĩnh viễn</span></div>
                        <ul class="plan-features">
                            <li>✓ Xem phim chất lượng HD</li>
                            <li>✓ Có quảng cáo khi xem</li>
                            <li>✗ Không xem được phim VIP</li>
                            <li>✗ Giới hạn thiết bị đăng nhập</li>
                        </ul>
                        <button class="btn-upgrade btn-free">Đang sử dụng</button>
                    </div>

                    <!-- VIP Monthly -->
                    <div class="pricing-card popular">
                        <div class="popular-badge">Phổ Biến</div>
                        <div class="plan-name">VIP Tháng</div>
                        <div class="plan-price">49.000đ<span>/tháng</span></div>
                        <ul class="plan-features">
                            <li>✓ Chất lượng 4K Ultra HD</li>
                            <li>✓ Không quảng cáo 100%</li>
                            <li>✓ Mở khóa toàn bộ phim rạp</li>
                            <li>✓ Đăng nhập 3 thiết bị</li>
                        </ul>
                        <button class="btn-upgrade btn-vip" onclick="upgradePlan('Monthly')">Nâng cấp ngay</button>
                    </div>

                    <!-- VIP Yearly -->
                    <div class="pricing-card">
                        <div class="plan-name">VIP Năm</div>
                        <div class="plan-price">449.000đ<span>/năm</span></div>
                        <ul class="plan-features">
                            <li>✓ Tất cả đặc quyền VIP</li>
                            <li>✓ Tiết kiệm 25% chi phí</li>
                            <li>✓ Quà tặng từ MovieZone</li>
                            <li>✓ Ưu tiên hỗ trợ 24/7</li>
                        </ul>
                        <button class="btn-upgrade btn-vip" onclick="upgradePlan('Yearly')">Đăng ký năm</button>
                    </div>
                </div>

                <section class="comparison-section">
                    <h3>So sánh đặc quyền</h3>
                    <table class="comparison-table">
                        <thead>
                            <tr>
                                <th class="feature-name">Tính năng</th>
                                <th>Miễn phí</th>
                                <th>VIP</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="feature-name">Kho phim miễn phí</td>
                                <td><span class="check-icon">✔</span></td>
                                <td><span class="check-icon">✔</span></td>
                            </tr>
                            <tr>
                                <td class="feature-name">Phim Rạp & Phim Bộ VIP</td>
                                <td><span class="cross-icon">✘</span></td>
                                <td><span class="check-icon">✔</span></td>
                            </tr>
                            <tr>
                                <td class="feature-name">Chất lượng 4K / HDR</td>
                                <td><span class="cross-icon">✘</span></td>
                                <td><span class="check-icon">✔</span></td>
                            </tr>
                            <tr>
                                <td class="feature-name">Không quảng cáo</td>
                                <td><span class="cross-icon">✘</span></td>
                                <td><span class="check-icon">✔</span></td>
                            </tr>
                            <tr>
                                <td class="feature-name">Tải phim xem Offline</td>
                                <td><span class="cross-icon">✘</span></td>
                                <td><span class="check-icon">✔</span></td>
                            </tr>
                        </tbody>
                    </table>
                </section>
            </div>

            <jsp:include page="footer.jsp" />

            <script src="assets/js/script.js"></script>
            <script>
                function upgradePlan(plan) {
                    const price = plan === 'Monthly' ? '49.000đ' : '449.000đ';
                    alert('Bạn đang chọn nâng cấp gói ' + plan + ' với giá ' + price + '.\nHệ thống đang chuyển hướng đến cổng thanh toán...');
                }
            </script>
        </body>

    </html>