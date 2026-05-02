<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="dao.MovieDao" %>
<%@ page import="model.Movie" %>
<%
    MovieDao movieDao = new MovieDao();
    List<Movie> trendingMovies = movieDao.getTrendingMovies(4);
    List<Movie> recentMovies = movieDao.getAllMovies();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MovieZone - Cinema Streaming Experience</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="dark-theme">
    <jsp:include page="header.jsp" />

    <!-- Hero Section -->
    <section class="hero" id="hero">
    </section>

    <!-- Genre Ticker Strip -->
    <div class="genre-ticker-wrap">
        <div class="genre-ticker-track">
            <!-- Set 1 -->
            <a href="movies.jsp?genre=trending" class="genre-pill">🔥 Trending</a>
            <a href="movies.jsp?genre=action" class="genre-pill">⚔️ Hành Động</a>
            <a href="movies.jsp?genre=romance" class="genre-pill">💖 Lãng Mạn</a>
            <a href="movies.jsp?genre=animation" class="genre-pill">🎨 Hoạt Hình</a>
            <a href="movies.jsp?genre=horror" class="genre-pill">👻 Kinh Dị</a>
            <a href="movies.jsp?genre=scifi" class="genre-pill">🚀 Khoa Học Viễn Tưởng</a>
            <a href="movies.jsp?genre=drama" class="genre-pill">🎭 Chính Kịch</a>
            <a href="movies.jsp?genre=comedy" class="genre-pill">😂 Hài Kịch</a>
            <a href="movies.jsp?genre=thriller" class="genre-pill">🔪 Tâm Lý Giật Gân</a>
            <a href="movies.jsp?genre=adventure" class="genre-pill">🗺️ Phiêu Lưu</a>
            <a href="movies.jsp?genre=fantasy" class="genre-pill">✨ Kỳ Ảo</a>
            <a href="movies.jsp?genre=crime" class="genre-pill">🕵️ Tội Phạm</a>
            <a href="movies.jsp?genre=documentary" class="genre-pill">🎙️ Tài Liệu</a>
            <a href="movies.jsp?genre=family" class="genre-pill">👨‍👩‍👧 Gia Đình</a>
            <!-- Set 2 -->
            <a href="movies.jsp?genre=trending" class="genre-pill">🔥 Trending</a>
            <a href="movies.jsp?genre=action" class="genre-pill">⚔️ Hành Động</a>
            <a href="movies.jsp?genre=romance" class="genre-pill">💖 Lãng Mạn</a>
            <a href="movies.jsp?genre=animation" class="genre-pill">🎨 Hoạt Hình</a>
            <a href="movies.jsp?genre=horror" class="genre-pill">👻 Kinh Dị</a>
            <a href="movies.jsp?genre=scifi" class="genre-pill">🚀 Khoa Học Viễn Tưởng</a>
            <a href="movies.jsp?genre=drama" class="genre-pill">🎭 Chính Kịch</a>
            <a href="movies.jsp?genre=comedy" class="genre-pill">😂 Hài Kịch</a>
            <a href="movies.jsp?genre=thriller" class="genre-pill">🔪 Tâm Lý Giật Gân</a>
            <a href="movies.jsp?genre=adventure" class="genre-pill">🗺️ Phiêu Lưu</a>
            <a href="movies.jsp?genre=fantasy" class="genre-pill">✨ Kỳ Ảo</a>
            <a href="movies.jsp?genre=crime" class="genre-pill">🕵️ Tội Phạm</a>
            <a href="movies.jsp?genre=documentary" class="genre-pill">🎙️ Tài Liệu</a>
            <a href="movies.jsp?genre=family" class="genre-pill">👨‍👩‍👧 Gia Đình</a>
        </div>
    </div>

    <!-- Trending Section -->
    <section class="trending-section">
        <h2 class="section-title">Phim Đang Xu Hướng</h2>
        <p class="section-subtitle">Những bộ phim được yêu thích nhất tuần này</p>
        
        <div class="movies-grid" id="trendingMovies">
            <% 
               if (trendingMovies != null && !trendingMovies.isEmpty()) {
                   for(Movie m : trendingMovies) { 
            %>
            <div class="movie-card">
                <a href="detail.jsp?id=<%= m.getId() %>" class="movie-poster-link">
                    <div class="movie-poster">
                        <img src="<%= (m.getPosterUrl() != null && !m.getPosterUrl().isEmpty()) ? m.getPosterUrl() : "assets/images/movie-default.jpg" %>" alt="<%= m.getTitle() %>" style="width:100%; height:100%; object-fit:cover;">
                        <% if(m.getAgeRating() != null && !m.getAgeRating().isEmpty()) { %>
                            <div class="age-badge"><%= m.getAgeRating() %></div>
                        <% } %>
                    </div>
                    <div class="movie-overlay">
                        <div class="movie-play-btn">▶</div>
                    </div>
                </a>
                <div class="movie-card-info">
                    <div class="movie-card-header">
                        <h4 class="movie-card-title"><%= m.getTitle() %></h4>
                        <span class="movie-card-rating">⭐ <%= m.getRating() %></span>
                    </div>
                </div>
            </div>
            <%     } 
               } else { %>
                <p style="color: #888; text-align: center; grid-column: 1/-1;">Chưa có phim xu hướng nào.</p>
            <% } %>
        </div>
    </section>

    <!-- Popular Section -->
    <section>
        <h2 class="section-title">Phim Phổ Biến</h2>
        <p class="section-subtitle">Những bộ phim được xem nhiều nhất</p>

        <div class="movies-grid" id="popularMovies">
            <% 
               if (recentMovies != null && !recentMovies.isEmpty()) {
                   int limit = 8;
                   int count = 0;
                   for(Movie m : recentMovies) { 
                       if(count >= limit) break;
            %>
            <div class="movie-card">
                <a href="detail.jsp?id=<%= m.getId() %>" class="movie-poster-link">
                    <div class="movie-poster">
                        <img src="<%= (m.getPosterUrl() != null && !m.getPosterUrl().isEmpty()) ? m.getPosterUrl() : "assets/images/movie-default.jpg" %>" alt="<%= m.getTitle() %>" style="width:100%; height:100%; object-fit:cover;">
                        <% if(m.getAgeRating() != null && !m.getAgeRating().isEmpty()) { %>
                            <div class="age-badge"><%= m.getAgeRating() %></div>
                        <% } %>
                        <% if(m.getPlanRequired().equals("PREMIUM")) { %>
                            <div class="premium-badge">VIP</div>
                        <% } %>
                    </div>
                    <div class="movie-overlay">
                        <div class="movie-play-btn">▶</div>
                    </div>
                </a>
                <div class="movie-card-info">
                    <div class="movie-card-header">
                        <h4 class="movie-card-title"><%= m.getTitle() %></h4>
                        <span class="movie-card-rating">⭐ <%= m.getRating() %></span>
                    </div>
                </div>
            </div>
            <%         count++;
                   } 
               } else { %>
                <p style="color: #888; text-align: center; grid-column: 1/-1;">Chưa có phim mới nào.</p>
            <% } %>
        </div>
    </section>

    <jsp:include page="footer.jsp" />
    <script src="assets/js/script.js"></script>
</body>
</html>