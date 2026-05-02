package service;

import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import model.Movie;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;

public class TMDBService {
    private static final String API_KEY = "97de353d6b6e606f8de3fa5228b7b6d6";
    private static final String BASE_URL = "https://api.themoviedb.org/3/movie/";
    private static final String IMAGE_BASE_URL = "https://image.tmdb.org/t/p/w500";

    public Movie fetchMovieDetails(String tmdbId) {
        try {
            String urlString = BASE_URL + tmdbId + "?api_key=" + API_KEY + "&language=vi-VN";
            URL url = new URL(urlString);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");

            if (conn.getResponseCode() == 200) {
                BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
                StringBuilder response = new StringBuilder();
                String line;
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
                reader.close();

                JsonObject json = JsonParser.parseString(response.toString()).getAsJsonObject();

                Movie movie = new Movie();
                movie.setTmdbId(tmdbId);
                movie.setTitle(json.get("title").getAsString());
                movie.setDescription(json.get("overview").getAsString());
                
                // Lấy ảnh poster
                if (!json.get("poster_path").isJsonNull()) {
                    movie.setPosterUrl(IMAGE_BASE_URL + json.get("poster_path").getAsString());
                }
                
                // Lấy điểm và năm sản xuất
                movie.setRating(json.get("vote_average").getAsDouble());
                String releaseDate = json.get("release_date").getAsString();
                movie.setReleaseDate(releaseDate);
                if (releaseDate != null && releaseDate.length() >= 4) {
                    movie.setReleaseYear(Integer.parseInt(releaseDate.substring(0, 4)));
                }

                // Lấy thể loại (ghép thành chuỗi)
                StringBuilder genres = new StringBuilder();
                json.getAsJsonArray("genres").forEach(g -> {
                    if (genres.length() > 0) genres.append(", ");
                    genres.append(g.getAsJsonObject().get("name").getAsString());
                });
                movie.setGenre(genres.toString());

                return movie;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
