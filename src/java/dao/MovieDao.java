package dao;

import dal.DBContext;
import model.Movie;
import model.Episode;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MovieDao {

    // =========================
    // GET ALL MOVIES
    // =========================
    public List<Movie> getAllMovies() {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY created_at DESC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapMovie(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // =========================
    // GET TRENDING MOVIES (Top views)
    // =========================
    public List<Movie> getTrendingMovies(int limit) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY views DESC LIMIT ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapMovie(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // =========================
    // GET MOVIES BY TYPE (Series or Standalone)
    // =========================
    public List<Movie> getMoviesByType(boolean isSeries) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies WHERE is_series = ? ORDER BY created_at DESC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, isSeries);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapMovie(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // =========================
    // GET EPISODES FOR A MOVIE
    // =========================
    public List<Episode> getEpisodesByMovieId(int movieId) {
        List<Episode> list = new ArrayList<>();
        String sql = "SELECT * FROM episodes WHERE movie_id = ? ORDER BY episode_number ASC";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Episode(
                    rs.getInt("id"),
                    rs.getInt("movie_id"),
                    rs.getInt("episode_number"),
                    rs.getString("title"),
                    rs.getString("video_url"),
                    rs.getInt("duration")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // =========================
    // GET MOVIE BY ID
    // =========================
    public Movie getMovieById(int id) {
        String sql = "SELECT * FROM movies WHERE id = ?";
        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapMovie(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // =========================
    // HELPER: MAP RESULT SET TO MOVIE OBJECT
    // =========================
    private Movie mapMovie(ResultSet rs) throws SQLException {
        Movie m = new Movie();
        m.setId(rs.getInt("id"));
        m.setTitle(rs.getString("title"));
        
        // Các cột an toàn (đã kiểm tra SQL)
        try { m.setTmdbId(rs.getString("tmdb_id")); } catch (Exception e) {}
        try { m.setDescription(rs.getString("description")); } catch (Exception e) {}
        try { m.setPosterUrl(rs.getString("poster_url")); } catch (Exception e) {}
        try { m.setVideoUrl(rs.getString("video_url")); } catch (Exception e) {}
        try { m.setTrailerUrl(rs.getString("trailer_url")); } catch (Exception e) {}
        try { m.setReleaseDate(rs.getString("release_date")); } catch (Exception e) {}
        try { m.setRating(rs.getDouble("rating")); } catch (Exception e) {}
        try { m.setDuration(rs.getInt("duration")); } catch (Exception e) {}
        try { m.setPlanRequired(rs.getString("plan_required")); } catch (Exception e) {}
        try { m.setSeries(rs.getBoolean("is_series")); } catch (Exception e) {}
        try { m.setViews(rs.getInt("views")); } catch (Exception e) {}
        try { m.setCategoryId(rs.getInt("category_id")); } catch (Exception e) {}
        try { m.setGenre(rs.getString("genre")); } catch (Exception e) {}
        try { m.setReleaseYear(rs.getInt("release_year")); } catch (Exception e) {}
        try { m.setAgeRating(rs.getString("age_rating")); } catch (Exception e) {}
        
        return m;
    }
}
