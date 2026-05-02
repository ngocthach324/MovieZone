# Database Design - Movie Management System

## 1. Entity Relationship Diagram (ERD) Logic
The database is designed to handle three types of movies within a unified structure using a `movie_type` discriminator, while separating specific attributes like episodes and cinema pricing into related tables.

## 2. Tables Schema

### 2.1 Users Table
| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `user_id` | INT (PK) | Identity(1,1) | Unique User ID |
| `username` | VARCHAR(50) | Not Null, Unique | Login name |
| `email` | VARCHAR(100)| Not Null, Unique | Contact email |
| `password` | VARCHAR(255)| Not Null | Hashed password |
| `zcoin_balance` | DECIMAL(18,2) | Default 0.00 | Virtual currency balance |

### 2.2 Movies Table (Core)
| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `movie_id` | INT (PK) | Identity(1,1) | Unique Movie ID |
| `title` | NVARCHAR(255)| Not Null | Film title |
| `description` | NVARCHAR(MAX)| | Plot summary |
| `movie_type` | ENUM | SERIES, MOVIE, CINEMA | Categorization |
| `country_id` | INT (FK) | References Countries | Origin country |
| `release_year` | INT | | Year of release |
| `star_rating` | DECIMAL(3,2) | Default 0.00 | Average user rating |
| `poster_url` | VARCHAR(500)| | Link to image |

### 2.3 Episodes Table (For TV Series)
| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `episode_id` | INT (PK) | Identity(1,1) | |
| `movie_id` | INT (FK) | References Movies | Links to a TV Series |
| `title` | NVARCHAR(255)| | Episode title |
| `episode_order`| INT | | Sequence (1, 2, 3...) |
| `video_url` | VARCHAR(500)| | Playback link |

### 2.4 Cinema_Details Table
| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `cinema_id` | INT (PK) | Identity(1,1) | |
| `movie_id` | INT (FK) | References Movies | Links to Cinema Movie |
| `showtime` | DATETIME | | Screening time |
| `price_zcoin` | DECIMAL(10,2) | Not Null | Cost in Zcoin |

### 2.5 Metadata Tables (Lookup)
* **`Genres` Table**: `genre_id`, `genre_name` (Stores the 24 genres).
* **`Countries` Table**: `country_id`, `country_name`.
* **`Movie_Genres` (Mapping)**: `movie_id`, `genre_id` (Many-to-Many relationship).

### 2.6 Interaction & Finance
* **`Favorites`**: `user_id`, `movie_id`.
* **`Comments`**: `comment_id`, `user_id`, `movie_id`, `content`, `created_at`.
* **`Zcoin_Transactions`**: `transaction_id`, `user_id`, `amount`, `type` (TOPUP/PURCHASE), `timestamp`.

## 3. Data Integrity Rules
1. **Series Logic**: Only movies with `movie_type = 'SERIES'` can have entries in the `Episodes` table.
2. **Purchase Logic**: A `Zcoin_Transaction` record must be created before a user can access a `CINEMA` type movie.
3. **Rating Calculation**: `star_rating` in the `Movies` table is a calculated average from the `Comments/Ratings` table.