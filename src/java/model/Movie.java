package model;

public class Movie {
    private int id;
    private String tmdbId;
    private String title;
    private String description;
    private String posterUrl;
    private String videoUrl;
    private String trailerUrl;
    private String releaseDate;
    private double rating;
    private int duration;
    private String planRequired;
    private boolean isSeries;
    private int views;
    private int categoryId;
    private String genre;
    private int releaseYear;
    private String ageRating;

    public Movie() {}

    public Movie(int id, String tmdbId, String title, String description, String posterUrl, 
                 String videoUrl, String trailerUrl, String releaseDate, double rating, 
                 int duration, String planRequired, boolean isSeries, int views, int categoryId, 
                 String genre, int releaseYear, String ageRating) {
        this.id = id;
        this.tmdbId = tmdbId;
        this.title = title;
        this.description = description;
        this.posterUrl = posterUrl;
        this.videoUrl = videoUrl;
        this.trailerUrl = trailerUrl;
        this.releaseDate = releaseDate;
        this.rating = rating;
        this.duration = duration;
        this.planRequired = planRequired;
        this.isSeries = isSeries;
        this.views = views;
        this.categoryId = categoryId;
        this.genre = genre;
        this.releaseYear = releaseYear;
        this.ageRating = ageRating;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTmdbId() { return tmdbId; }
    public void setTmdbId(String tmdbId) { this.tmdbId = tmdbId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getPosterUrl() { return posterUrl; }
    public void setPosterUrl(String posterUrl) { this.posterUrl = posterUrl; }

    public String getVideoUrl() { return videoUrl; }
    public void setVideoUrl(String videoUrl) { this.videoUrl = videoUrl; }

    public String getTrailerUrl() { return trailerUrl; }
    public void setTrailerUrl(String trailerUrl) { this.trailerUrl = trailerUrl; }

    public String getReleaseDate() { return releaseDate; }
    public void setReleaseDate(String releaseDate) { this.releaseDate = releaseDate; }

    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }

    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }

    public String getPlanRequired() { return planRequired; }
    public void setPlanRequired(String planRequired) { this.planRequired = planRequired; }

    public boolean isSeries() { return isSeries; }
    public void setSeries(boolean series) { isSeries = series; }

    public int getViews() { return views; }
    public void setViews(int views) { this.views = views; }

    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }

    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }

    public int getReleaseYear() { return releaseYear; }
    public void setReleaseYear(int releaseYear) { this.releaseYear = releaseYear; }

    public String getAgeRating() { return ageRating; }
    public void setAgeRating(String ageRating) { this.ageRating = ageRating; }
}
