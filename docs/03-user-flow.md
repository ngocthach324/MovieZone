# User Flow - Movie Management System

## 1. Authentication & Onboarding
1. **User lands on Home Page** (Browse public content).
2. **User clicks Login/Sign-up**.
3. **System validates credentials**.
4. **User redirected to Home** with personalized "Favorites" and "Zcoin Balance" visible on Navbar.

## 2. Premium Content Purchase (Zcoin Flow)
1. **User navigates to "Cinema Movies"** section.
2. **User selects a Movie** to view details (Showtimes, Price in Zcoin).
3. **User clicks "Purchase/Book"**.
4. **System checks Zcoin Balance**:
    - **If Balance >= Price**: Deduct Zcoin -> Mark Movie as "Unlocked" -> Grant access to Watch/Ticket.
    - **If Balance < Price**: Prompt user to "Top-up Zcoin".
5. **System logs transaction** and updates the UI.

## 3. TV Series Viewing & Auto-Next
1. **User selects a TV Series**.
2. **User enters Detail Page** -> Views list of Episodes.
3. **User clicks "Play"** on Episode 1.
4. **Video Player starts**.
5. **Episode ends**:
    - System shows a 5-second countdown.
    - **Auto-Next triggers**: System fetches metadata for Episode 2 and starts playback automatically.

## 4. Genre & Country Filtering
1. **User clicks "Genres"** on Navbar.
2. **User selects a Genre** (e.g., "Sci-Fi").
3. **User applies "Country" filter** (e.g., "South Korea").
4. **System displays filtered results** in a grid layout.

## 5. Favorite Management
1. **User browses any movie/series**.
2. **User clicks "Heart" icon**.
3. **System adds ID to User's Favorite List** in Database.
4. **User navigates to Profile/Favorites** to view all saved content.