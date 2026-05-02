Product Requirements Document (PRD): Movie Management System
1. Project Overview
The Movie Management System is a high-end digital platform designed to catalog, manage, and monetize cinematic content. The system organizes media into TV Series, Standalone Movies, and Cinema Movies, featuring a dedicated virtual currency (Zcoin) for premium content access.

2. Project Goals
Structured Content Management: Precise categorization using metadata including formats, genres, and Country of origin.

Monetization Engine: Implementation of Zcoin to handle premium transactions for cinema releases.

Seamless Navigation: A comprehensive navbar for easy access to various content types and genres.

Personalization: Enhanced user engagement through "Favorites," ratings, and localized content filtering.

3. Scope of Content
3.1 Global Attributes (All Movies)
Every movie entry, regardless of category, must include:

Title, Description, and Star Rating.

Genre(s): (From the 24 predefined categories).

Country: The origin of the film (e.g., Vietnam, USA, Korea, Japan).

Comments: User-generated feedback.

3.2 Category Specifics
TV Series: Includes Episode Count, Release Year, and Auto-Next functionality.

Standalone Movies: Includes Cast/Actors and Release Year.

Cinema Movies: Includes Showtimes, Zcoin Price, and Cast/Actors.

4. Functional Requirements
4.1 Navigation Bar (Sitemap)
The UI must feature a persistent Navbar with the following sections:

Home: Featured content and trending titles.

Standalone Movies: Filterable list of feature films.

TV Series: Catalog of multi-episode shows.

Cinema Movies: Premium content available for purchase/booking.

Genres: Dropdown or dedicated page for the 24 specific genres.

Zcoin: Wallet management, top-up options, and transaction history.

4.2 Key Features
FR-01: Zcoin Transaction System: Users must spend Zcoins to access or book Cinema Movies. The system tracks the balance for each user account.

FR-02: Favorites Library: A personalized section for users to save any content type.

FR-03: Auto-Playback Logic: Seamless transition between episodes for TV Series.

FR-04: Localization: Ability to filter or view movies based on the Country attribute.

5. UI/UX Requirements
Primary Theme: Dark Mode. * Zcoin Visuals: The Zcoin section and price tags should use a distinct accent color (e.g., Gold or Amber) to differentiate from free content.

Responsive Navbar: The six core sections (Home, Movies, Series, Cinema, Genres, Zcoin) must be clearly accessible on both desktop and mobile.

6. Technical Constraints & Logic
Wallet Security: Zcoin balances must be updated server-side to prevent tampering.

Data Normalization: Countries and Genres should be managed as relational entities to ensure consistency.

Purchase State: The system must verify if a user has "unlocked" a Cinema Movie via Zcoin before allowing access.