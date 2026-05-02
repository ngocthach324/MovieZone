<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="dao.MovieDao" %>
<%@ page import="model.Movie" %>
<%
    MovieDao movieDao = new MovieDao();
    List<Movie> seriesMovies = movieDao.getMoviesByType(true); // true = Series
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phim Bộ - MovieZone</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="dark-theme">
    <jsp:include page="header.jsp" />

    <div class="container">
        <h2 class="section-title">Phim Bộ</h2>
        <p class="section-subtitle" style="margin-bottom: 2rem;">Kho phim bộ chọn lọc với trải nghiệm xem mượt mà</p>
        
        <!-- Bộ Lọc -->
        <div class="filters">
            <div class="filter-group">
                <label>Thể Loại:</label>
                <select id="genreFilter">
                    <option value="">Tất Cả Thể Loại</option>
                    <option value="drama">Chính kịch</option>
                    <option value="thriller">Kịch tính</option>
                    <option value="fantasy">Thần kỳ</option>
                    <option value="comedy">Hài kịch</option>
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

        <!-- Lưới Series -->
        <div class="movie-grid">
            <%
                if (seriesMovies != null && !seriesMovies.isEmpty()) {
                    for (Movie m : seriesMovies) {
            %>
            <a href="detail.jsp?id=<%= m.getId() %>" class="movie-card">
                <div class="movie-poster">
                    <img src="<%= (m.getPosterUrl() != null && !m.getPosterUrl().isEmpty()) ? m.getPosterUrl() : "assets/images/movie-default.jpg" %>" alt="<%= m.getTitle() %>">
                    <% if(m.getPlanRequired().equals("PREMIUM")) { %>
                        <div class="premium-badge">VIP</div>
                    <% } %>
                </div>
                <div class="movie-card-info">
                    <div class="movie-card-header">
                        <h4 class="movie-card-title"><%= m.getTitle() %></h4>
                        <span class="movie-card-rating">⭐ <%= m.getRating() %></span>
                    </div>
                </div>
            </a>
            <% 
                    } 
                } else { 
            %>
                <p style="color: #888; text-align: center; grid-column: 1/-1;">Hiện chưa có phim bộ nào trong danh sách.</p>
            <% } %>
        </div>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="assets/js/script.js"></script>
</body>
</html>