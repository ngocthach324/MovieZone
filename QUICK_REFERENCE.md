# MovieZone UI - Quick Reference Guide

## 🎯 Quick Start

### Color Palette Reference
```
🟫 Primary Black        #0b0b0b  ▫️ Secondary Black      #1a1a1a
🟪 Tertiary Black      #2d2d2d  ▪️ Dark Gray            #404040
🟨 Accent Gold         #f5c518  ⭐ Gold Glow            #ffd700
⚪ Text Primary         #ffffff  ⬜ Text Secondary        #e0e0e0
⬜ Light Gray          #b0b0b0  ⬜ Medium Gray          #555555
```

---

## 🧩 Component Copy-Paste Guide

### 1. Hero Section
```html
<section class="hero" id="hero">
    <div class="hero-content">
        <h2>Your Headline Here</h2>
        <p>Your subtitle or description</p>
        <div class="hero-buttons">
            <a href="#" class="btn btn-primary">Primary Action</a>
            <a href="#" class="btn btn-secondary">Secondary Action</a>
        </div>
    </div>
</section>
```

### 2. Section with Title
```html
<section>
    <h2 class="section-title">Section Title</h2>
    <p class="section-subtitle">Section description</p>
    <!-- Your content here -->
</section>
```

### 3. Movie Card
```html
<div class="movie-card">
    <div class="movie-poster">
        <img src="image.jpg" alt="Movie Title">
    </div>
    <div class="movie-info">
        <div class="movie-title">Movie Title</div>
        <div class="movie-meta">
            <span>2024</span>
            <div class="movie-rating">
                <span class="star">★</span>
                <span>8.5</span>
            </div>
        </div>
        <a href="detail.jsp?id=1" class="btn-view">View Details</a>
    </div>
</div>
```

### 4. Button Variations
```html
<!-- Primary Button -->
<button class="btn btn-primary">Primary Action</button>

<!-- Secondary Button -->
<button class="btn btn-secondary">Secondary Action</button>

<!-- Movie Card Button -->
<a href="#" class="btn-view">View Details</a>

<!-- Navigation Link -->
<a href="#" class="nav-link">Menu Item</a>
```

### 5. Login Form
```html
<div class="auth-card">
    <div class="auth-content">
        <div class="auth-header">
            <div class="auth-logo">🎬</div>
            <h2>Sign In</h2>
            <p class="auth-subtitle">Subtitle text</p>
        </div>
        
        <form class="auth-form">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" placeholder="user@example.com">
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" placeholder="••••••••">
            </div>
            
            <button type="submit" class="btn-submit">Sign In</button>
        </form>
    </div>
</div>
```

---

## 🎨 CSS Classes Reference

### Layout Classes
- `.hero` - Fullscreen hero section (100vh)
- `.section-title` - Section heading with gold underline
- `.section-subtitle` - Section description text
- `.movies-grid` - Responsive grid for cards
- `.categories-grid` - Grid for category cards

### Component Classes
- `.navbar` - Navigation bar (add `.scrolled` class on scroll)
- `.nav-link` - Navigation menu item
- `.logo` - Logo container
- `.auth-card` - Authentication card container
- `.auth-content` - Content wrapper inside auth-card
- `.auth-header` - Auth page header
- `.auth-form` - Form container
- `.form-group` - Single form field container

### Button Classes
- `.btn` - Base button class (combine with type)
- `.btn-primary` - Gold button with black text
- `.btn-secondary` - Gold outline button
- `.btn-submit` - Form submission button
- `.btn-view` - Movie card action button
- `.btn-login` - Navigation login button
- `.btn-register` - Navigation register button

### Card Classes
- `.movie-card` - Movie card container
- `.movie-poster` - Poster image container
- `.movie-info` - Movie info overlay
- `.movie-title` - Movie title text
- `.movie-meta` - Release year and rating
- `.movie-rating` - Star rating display
- `.category-card` - Genre category card

### Animation Classes
- `.animate-fade-up` - Fade in and slide up animation
- `.animate-fade-in` - Simple fade in animation
- `.animate-slide-in` - Slide in from left animation

### Utility Classes
- `.dark-theme` - Dark theme styling (on body)
- `.scrolled` - Applied to navbar on scroll
- `.active` - Active/current navigation link
- `.loading` - Loading spinner

---

## 📐 Common Sizes

### Typography
| Element | Size | Weight | Case |
|---------|------|--------|------|
| H1 | 3.5rem | 700 | uppercase |
| H2 | 2.5rem | 700 | uppercase |
| H3 | 1.5rem | 700 | - |
| Body | 1rem | 400 | - |
| Small | 0.9rem | 500 | - |

### Spacing
| Size | Value |
|------|-------|
| Small | 0.5rem |
| Medium | 1rem |
| Large | 1.5rem |
| XLarge | 2rem |
| Section | 5rem |

### Radii
| Element | Radius |
|---------|--------|
| Cards | 12px |
| Buttons | 8px |
| Inputs | 8px |
| Chips | 30px |

---

## 🎬 Hover & Interaction Effects

### Movie Card Hover
```css
/* Scales up, lifts, and glows */
transform: translateY(-12px) scale(1.02);
box-shadow: 0 0 40px rgba(245, 197, 24, 0.6);
border-color: #f5c518;
```

### Button Hover
```css
/* Lifts with enhanced glow */
transform: translateY(-4px);
box-shadow: 0 0 40px rgba(245, 197, 24, 0.6);
```

### Input Focus
```css
/* Gold border and subtle glow */
border-color: #f5c518;
box-shadow: 0 0 20px rgba(245, 197, 24, 0.2);
```

---

## 📱 Responsive Breakpoints

```css
/* Desktop (default) */
width > 1024px

/* Tablet */
@media (max-width: 1024px)

/* Mobile */
@media (max-width: 768px)

/* Small Mobile */
@media (max-width: 480px)
```

### Grid Adjustments
- Desktop: 6 columns (200px min)
- Tablet: 4 columns (150px min)
- Mobile: 3 columns (120px min)
- Small Mobile: 2 columns (auto)

---

## 🎯 JavaScript Integration

### Navbar Scroll Effect
```javascript
// Automatically applied when page loads
// Adds .scrolled class when scrollTop > 100px
// Removes class when scrollTop < 100px
```

### Intersection Observer (Animations)
```javascript
// Automatically triggers .animate-fade-up on all elements
// when they enter viewport
// No manual setup required - just add classes to elements
```

### Form Validation
```javascript
// Use onsubmit event on forms
// Call validation function to check fields
// Return false to prevent submission
```

---

## 🔄 Common Patterns

### Adding a New Movie Section
```html
<section class="trending-section">
    <div class="trending-badge">🔥 Trending</div>
    <h2 class="section-title">Section Name</h2>
    <p class="section-subtitle">Description</p>
    
    <div class="movies-grid">
        <!-- Movie cards go here -->
    </div>
</section>
```

### Adding a Category Grid
```html
<section>
    <h2 class="section-title">Categories</h2>
    <div class="categories-grid">
        <a href="#" class="category-card">
            <span class="category-name">Action</span>
        </a>
        <!-- More categories -->
    </div>
</section>
```

### Adding Navigation Links
```html
<li><a href="page.jsp" class="nav-link">Menu Item</a></li>
<!-- Active link -->
<li><a href="#" class="nav-link active">Current</a></li>
<!-- With dropdown -->
<li class="dropdown">
    <a href="#" class="nav-link">Parent</a>
    <div class="dropdown-menu">
        <a href="#">Child 1</a>
        <a href="#">Child 2</a>
    </div>
</li>
```

---

## ⚙️ Customization

### Change Accent Color
```css
:root {
    --accent-gold: #YOUR_COLOR;
    --gold-glow: #YOUR_LIGHTER_COLOR;
}
```

### Change Text Color
```css
:root {
    --text-primary: #YOUR_COLOR;
    --text-secondary: #YOUR_LIGHTER_COLOR;
}
```

### Adjust Animation Speed
```css
/* Find these in style.css and adjust duration */
transition: all 0.3s ease; /* Change 0.3s */
animation: fadeInUp 0.8s ease forwards; /* Change 0.8s */
```

---

## 🐛 Troubleshooting

### Navbar Not Scrolling?
- Check if `id="navbar"` is on navbar element
- Verify script.js is loaded
- Check browser console for errors

### Animations Not Triggering?
- Ensure elements are in viewport
- Check if `.animate-*` classes are applied
- Verify Intersection Observer is supported (all modern browsers)

### Styling Not Applied?
- Clear browser cache (Ctrl+Shift+Delete)
- Check CSS file path is correct
- Verify no conflicting inline styles
- Check CSS specificity

### Mobile Layout Issues?
- Test at 480px, 768px, 1024px widths
- Check viewport meta tag exists
- Verify no fixed pixel widths on containers
- Test on actual mobile devices

---

## 📚 File Locations

| File | Location | Purpose |
|------|----------|---------|
| Main CSS | `/web/assets/css/style.css` | All component styles |
| Auth CSS | `/web/assets/css/auth.css` | Login/Register pages |
| JavaScript | `/web/assets/js/script.js` | Interactive effects |
| Homepage | `/web/index.jsp` | Main page template |
| Login | `/web/login.jsp` | Login page |
| Register | `/web/register.jsp` | Registration page |

---

## 🎓 Best Practices

✓ Always use semantic HTML (`<section>`, `<header>`, `<nav>`)
✓ Apply classes for styling, avoid inline styles
✓ Use CSS variables for colors
✓ Test on mobile devices
✓ Keep animation times consistent (0.3s for interactions)
✓ Use gold (#f5c518) for all primary actions
✓ Maintain 12px minimum radius for cards
✓ Add hover states to all interactive elements
✓ Use proper heading hierarchy (h1 > h2 > h3)
✓ Test keyboard navigation on auth pages

---

## 📞 Support Resources

- **Color Palette**: See DESIGN_DOCUMENTATION.md
- **Component Examples**: Check existing JSP files
- **CSS Variables**: Root section in style.css
- **Animations**: @keyframes in style.css
- **Responsive**: @media queries at end of style.css

---

**Last Updated**: 2024
**Version**: 1.0
**Status**: Production Ready
