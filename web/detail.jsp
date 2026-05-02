<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Phim - MovieZone</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="dark-theme">
    <jsp:include page="header.jsp" />

    <div class="container detail-container">
        <%
            String id = request.getParameter("id");
            if (id == null) id = "1";
            
            // Sample movie data
            String title = "The Dark Knight";
            String year = "2008";
            String genre = "Action, Crime, Drama";
            String country = "USA";
            String rating = "4.9";
            String cast = "Christian Bale, Heath Ledger, Aaron Eckhart";
            String director = "Christopher Nolan";
            String description = "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest tests to fight injustice and confront violence with violence.";
            String runtime = "2h 32m";
        %>
        
        <div class="detail-header">
            <div class="detail-poster">
                <img src="assets/images/movie-detail.jpg" alt="<%= title %>">
            </div>
            
            <div class="detail-info">
                <h1><%= title %></h1>
                
                <div class="detail-meta">
                    <span class="badge">📅 <%= year %></span>
                    <span class="badge">⏱️ <%= runtime %></span>
                    <span class="badge">🌍 <%= country %></span>
                    <span class="badge rating-badge">⭐ <%= rating %>/5</span>
                </div>

                <div class="detail-section">
                    <h3>Thể Loại</h3>
                    <p><%= genre %></p>
                </div>

                <div class="detail-section">
                    <h3>Đạo Diễn</h3>
                    <p><%= director %></p>
                </div>

                <div class="detail-section">
                    <h3>Diễn Viên</h3>
                    <p><%= cast %></p>
                </div>

                <div class="detail-section">
                    <h3>Mô Tả</h3>
                    <p><%= description %></p>
                </div>

                <div class="detail-buttons">
                    <button class="btn btn-primary" onclick="addToFavorites()">⭐ Thêm Vào Yêu Thích</button>
                    <button class="btn btn-secondary" onclick="playMovie()">▶️ Phát Ngay</button>
                </div>
            </div>
        </div>

        <!-- Comments Section -->
        <section class="comments-section">
            <h3>Đánh Giá Người Dùng</h3>
            
            <div class="add-comment">
                <h4>Để Lại Đánh Giá</h4>
                <form>
                    <div class="form-group">
                        <label>Xếp Hạng:</label>
                        <select name="rating">
                            <option value="">Chọn Xếp Hạng</option>
                            <option value="5">⭐ 5 Sao</option>
                            <option value="4">⭐ 4 Sao</option>
                            <option value="3">⭐ 3 Sao</option>
                            <option value="2">⭐ 2 Sao</option>
                            <option value="1">⭐ 1 Sao</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Bình Luận:</label>
                        <textarea name="comment" rows="4" placeholder="Chia sẻ ý kiến của bạn..."></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Gửi Đánh Giá</button>
                </form>
            </div>

            <div class="comments-list">
                <%
                    String[] reviewers = {"John Doe", "Jane Smith", "Mike Johnson"};
                    String[] reviews = {"Masterpiece! Heath Ledger's performance is unforgettable.", 
                                       "One of the best superhero movies ever made.",
                                       "Christopher Nolan at his finest!"};
                    String[] reviewRatings = {"5", "5", "5"};
                    
                    for (int i = 0; i < reviewers.length; i++) {
                %>
                <div class="comment">
                    <div class="comment-header">
                        <strong><%= reviewers[i] %></strong>
                        <span class="comment-rating">⭐ <%= reviewRatings[i] %>/5</span>
                    </div>
                    <p><%= reviews[i] %></p>
                </div>
                <% } %>
            </div>
        </section>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="assets/js/script.js"></script>
    <script>
        function addToFavorites() {
            alert('Đã thêm vào Yêu Thích!');
        }
        
        function playMovie() {
            alert('Bắt đầu phát...');
            window.location.href = 'player.jsp';
        }
    </script>
</body>
</html>

