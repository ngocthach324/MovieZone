package model;

public class Episode {
    private int id;
    private int movieId;
    private int episodeNumber;
    private String title;
    private String videoUrl;
    private int duration;

    public Episode() {}

    public Episode(int id, int movieId, int episodeNumber, String title, String videoUrl, int duration) {
        this.id = id;
        this.movieId = movieId;
        this.episodeNumber = episodeNumber;
        this.title = title;
        this.videoUrl = videoUrl;
        this.duration = duration;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getMovieId() { return movieId; }
    public void setMovieId(int movieId) { this.movieId = movieId; }

    public int getEpisodeNumber() { return episodeNumber; }
    public void setEpisodeNumber(int episodeNumber) { this.episodeNumber = episodeNumber; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getVideoUrl() { return videoUrl; }
    public void setVideoUrl(String videoUrl) { this.videoUrl = videoUrl; }

    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }
}
