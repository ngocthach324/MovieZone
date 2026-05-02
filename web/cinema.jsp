<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phim Rạp - MovieZone</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="dark-theme">
    <jsp:include page="header.jsp" />

    <div class="container">
        <h2 class="section-title">Phim Rạp</h2>
        <p class="section-subtitle" style="margin-bottom: 2rem;">Trải nghiệm điện ảnh đỉnh cao với công nghệ màn ảnh rộng</p>

        <!-- Bộ Lọc -->
        <div class="filters">
            <div class="filter-group">
                <label>Thể Loại:</label>
                <select id="genreFilter">
                    <option value="">Tất Cả Thể Loại</option>
                    <option value="action">Hành động</option>
                    <option value="drama">Chính kịch</option>
                    <option value="scifi">Khoa học viễn tưởng</option>
                    <option value="horror">Kinh dị</option>
                    <option value="animation">Hoạt hình</option>
                </select>
            </div>

            <div class="filter-group">
                <label>Quốc Gia:</label>
                <select id="countryFilter">
                    <option value="">Tất Cả Quốc Gia</option>
                    <option value="usa">Mỹ</option>
                    <option value="korea">Hàn Quốc</option>
                    <option value="japan">Nhật Bản</option>
                    <option value="vietnam">Việt Nam</option>
                </select>
            </div>

            <div class="filter-group">
                <label>Đánh Giá:</label>
                <select id="ratingFilter">
                    <option value="">Tất cả</option>
                    <option value="asc">Từ thấp đến cao</option>
                    <option value="desc">Từ cao đến thấp</option>
                </select>
            </div>

            <div class="filter-group">
                <label>Năm:</label>
                <input type="number" id="yearFilter" min="2000" max="2024" placeholder="Năm">
            </div>

            <div class="filter-group checkbox-group">
                <input type="checkbox" id="hotFilter">
                <label for="hotFilter">🔥 Hot</label>
            </div>
        </div>

        <!-- Lưới Phim Rạp -->
        <div class="movie-grid">
            <%
                String[] cinemaMovies = {"Dune: Part Two", "Oppenheimer", "Killers of the Flower Moon", 
                                        "The Iron Claw", "Beetlejuice Beetlejuice", "A Thousand and One", 
                                        "Godzilla x Kong", "The Brutalist", "Poor Things", "American Fiction"};
                String[] zcoins = {"500", "450", "400", "350", "300", "280", "450", "380", "320", "300"};
                String[] showtimes = {"2 giờ", "3 giờ 10 phút", "3 giờ 26 phút", "2 giờ 4 phút", "1 giờ 44 phút",
                                      "1 giờ 38 phút", "2 giờ 24 phút", "3 giờ 5 phút", "2 giờ 19 phút", "1 giờ 57 phút"};
                String[] ratings = {"4.7", "4.8", "4.6", "4.5", "4.4", "4.3", "4.6", "4.7", "4.5", "4.6"};
                
                for (int i = 0; i < cinemaMovies.length; i++) {
            %>
            <div class="movie-card cinema-card">
                <div class="movie-poster">
                    <img src="assets/images/cinema-<%= i+1 %>.jpg" alt="<%= cinemaMovies[i] %>">
                    <div class="price-badge" style="background: var(--accent-gold); border-radius: 4px; padding: 2px 8px;">
                        <span class="vip-text" style="color: #000; font-weight: 800; font-size: 0.75rem;">VIP</span>
                    </div>
                </div>
                <h4><%= cinemaMovies[i] %></h4>
                <p class="duration">⏱️ <%= showtimes[i] %></p>
                <p class="rating">⭐ <%= ratings[i] %>/5</p>
                <div class="cinema-buttons">
                    <a href="detail.jsp?id=cinema<%= i+1 %>" class="btn-view">Chi Tiết</a>
                    <button class="btn-book" onclick="window.location.href='premium.jsp'">Xem Ngay</button>
                </div>
            </div>
            <% } %>
        </div>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="assets/js/script.js"></script>
    <script>
        function bookMovie(movieId, zcoins) {
            alert('Đặt phim #' + movieId + ' với ' + zcoins + ' Zcoins\nChuyển hướng đến thanh toán...');
            // Redirect to booking/payment page
            window.location.href = 'zcoin.jsp?action=book&movie_id=' + movieId + '&amount=' + zcoins;
        }
    </script>
</body>
</html>