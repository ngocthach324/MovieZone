// ===================================
// MovieZone - Cinematic Interactive Effects
// =================================== 

// ===== GENRE TICKER - JS DRIVEN WITH SMOOTH SLOWDOWN =====
(function() {
    const wrap  = document.querySelector('.genre-ticker-wrap');
    const track = document.querySelector('.genre-ticker-track');
    if (!wrap || !track) return;

    const NORMAL_SPEED = 0.6;   // px per frame (normal)
    const DECEL_FACTOR = 0.04;  // how fast it decelerates (higher = faster stop)
    const ACCEL_FACTOR = 0.018; // how fast it re-accelerates (lower = smoother ease-in)

    let pos          = 0;
    let currentSpeed = NORMAL_SPEED;
    let targetSpeed  = NORMAL_SPEED;
    let halfWidth    = 0;

    // Wait for layout so scrollWidth is correct
    requestAnimationFrame(() => {
        halfWidth = track.scrollWidth / 2;
    });

    function tick() {
        // Smooth interpolation toward target speed
        const diff = targetSpeed - currentSpeed;
        if (targetSpeed < currentSpeed) {
            // decelerating — faster ease-out
            currentSpeed += diff * DECEL_FACTOR;
            if (currentSpeed < 0.001) currentSpeed = 0;
        } else if (targetSpeed > currentSpeed) {
            // accelerating — slower ease-in
            currentSpeed += diff * ACCEL_FACTOR;
            if (currentSpeed > NORMAL_SPEED - 0.001) currentSpeed = NORMAL_SPEED;
        }

        pos -= currentSpeed;

        // Seamless loop: once we've moved half the track, reset
        if (halfWidth > 0 && Math.abs(pos) >= halfWidth) {
            pos += halfWidth;
        }

        track.style.transform = `translateX(${pos}px)`;
        requestAnimationFrame(tick);
    }

    // Hover on the WRAP (covers all pills inside)
    wrap.addEventListener('mouseenter', () => { targetSpeed = 0; });
    wrap.addEventListener('mouseleave', () => { targetSpeed = NORMAL_SPEED; });

    tick();
})();

// ===== NAV SEARCH =====
function toggleSearch() {
    const dropdown = document.getElementById('searchDropdown');
    const btn      = document.getElementById('searchToggle');
    const input    = document.getElementById('searchInput');
    const overlay  = document.getElementById('searchOverlay');
    const isOpen   = dropdown.classList.contains('open');

    if (isOpen) {
        closeSearch();
    } else {
        dropdown.classList.add('open');
        btn.classList.add('active');
        if (overlay) overlay.classList.add('active');
        setTimeout(() => input.focus(), 80);
    }
}

function closeSearch() {
    const dropdown = document.getElementById('searchDropdown');
    const btn      = document.getElementById('searchToggle');
    const input    = document.getElementById('searchInput');
    const overlay  = document.getElementById('searchOverlay');

    if (dropdown) dropdown.classList.remove('open');
    if (btn) btn.classList.remove('active');
    if (overlay) overlay.classList.remove('active');
    if (input) input.value = '';
}

function handleSearch(e) {
    if (e.key === 'Enter') {
        const query = document.getElementById('searchInput').value.trim();
        if (query) window.location.href = 'movies.jsp?search=' + encodeURIComponent(query);
    }
    if (e.key === 'Escape') {
        closeSearch();
    }
}

document.addEventListener('click', (e) => {
    const dropdown = document.getElementById('searchDropdown');
    const btn      = document.getElementById('searchToggle');
    if (!dropdown || !btn) return;
    // Don't close if clicking inside dropdown or on the toggle button
    if (!dropdown.contains(e.target) && !btn.contains(e.target)) {
        closeSearch();
    }
});

// ===== AUTH MODAL =====
function openAuthModal() {
    document.getElementById('authModalOverlay').classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeAuthModal(event) {
    if (event === null || event.target === document.getElementById('authModalOverlay')) {
        document.getElementById('authModalOverlay').classList.remove('active');
        document.body.style.overflow = '';
    }
}

function switchToRegister() {
    const login = document.getElementById('loginForm');
    const register = document.getElementById('registerForm');
    login.classList.add('hidden');
    register.classList.remove('hidden');
    // Re-trigger animation
    register.style.animation = 'none';
    register.offsetHeight; // reflow
    register.style.animation = '';
}

function switchToLogin() {
    const login = document.getElementById('loginForm');
    const register = document.getElementById('registerForm');
    register.classList.add('hidden');
    login.classList.remove('hidden');
    login.style.animation = 'none';
    login.offsetHeight;
    login.style.animation = '';
}

// Close on ESC key
document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') closeAuthModal(null);
});

// ===== NAVBAR SCROLL EFFECT =====
const navbar = document.getElementById('navbar');
let lastScrollTop = 0;

window.addEventListener('scroll', () => {
    let scrollTop = window.pageYOffset || document.documentElement.scrollTop;

    if (scrollTop > 100) {
        navbar.classList.add('scrolled');
    } else {
        navbar.classList.remove('scrolled');
    }

    lastScrollTop = scrollTop <= 0 ? 0 : scrollTop;
});

// ===== SMOOTH NAVIGATION =====
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({ behavior: 'smooth' });
        }
    });
});

// ===== INTERSECTION OBSERVER FOR SCROLL ANIMATIONS =====
const observerOptions = {
    threshold: 0.15,
    rootMargin: '0px 0px -50px 0px'
};

const scrollObserver = new IntersectionObserver((entries, observer) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.remove('js-hidden');
            entry.target.classList.add('animate-fade-up');
            observer.unobserve(entry.target);
        }
    });
}, observerOptions);

// Set up elements for scroll animation (added footer and premium selectors)
const elements = document.querySelectorAll('.movie-card, .category-card, .section-title, .section-subtitle, .filter-section, .filters, .cinema-card, .footer-brand, .footer-links-column, .footer-bottom, .footer-watermark, .premium-header, .pricing-card, .comparison-section, .comparison-table tr');

elements.forEach((el) => {
    el.classList.add('js-hidden');
    scrollObserver.observe(el);
});

// Delay theo vị trí LEFT → RIGHT thực tế
function applyStaggerByPosition() {
    const sorted = Array.from(elements).sort((a, b) => {
        const rectA = a.getBoundingClientRect();
        const rectB = b.getBoundingClientRect();

        // Ưu tiên hàng trước (top nhỏ hơn)
        if (Math.abs(rectA.top - rectB.top) > 10) {
            return rectA.top - rectB.top;
        }

        // Cùng hàng → sort trái → phải
        return rectA.left - rectB.left;
    });

    sorted.forEach((el, index) => {
        el.style.animationDelay = `${index * 0.15}s`; // chỉnh chậm/nhanh ở đây
    });
}

// Gọi sau khi DOM load
window.addEventListener('load', applyStaggerByPosition);

// ===== MOVIE CARD INTERACTIONS =====
const movieCards = document.querySelectorAll('.movie-card');

movieCards.forEach((card) => {
    // Click to navigate
    card.addEventListener('click', function (e) {
        if (e.target.tagName !== 'A') {
            const detailLink = this.querySelector('.btn-view');
            if (detailLink) {
                window.location.href = detailLink.getAttribute('href');
            }
        }
    });

    // Hover effect enhancement
    card.addEventListener('mouseenter', function () {
        this.style.zIndex = 10;
    });

    card.addEventListener('mouseleave', function () {
        this.style.zIndex = 1;
    });
});

// ===== CATEGORY CARDS INTERACTION =====
const categoryCards = document.querySelectorAll('.category-card');

categoryCards.forEach((card) => {
    card.addEventListener('mouseenter', function () {
        this.style.transform = 'translateY(-8px)';
    });

    card.addEventListener('mouseleave', function () {
        this.style.transform = 'translateY(0)';
    });
});

// ===== FILTER FUNCTIONALITY =====
const genreFilter = document.getElementById('genreFilter');
const countryFilter = document.getElementById('countryFilter');
const yearFilter = document.getElementById('yearFilter');

if (genreFilter) {
    genreFilter.addEventListener('change', filterMovies);
}
if (countryFilter) {
    countryFilter.addEventListener('change', filterMovies);
}
if (yearFilter) {
    yearFilter.addEventListener('change', filterMovies);
}

function filterMovies() {
    const genre = genreFilter ? genreFilter.value : '';
    const country = countryFilter ? countryFilter.value : '';
    const year = yearFilter ? yearFilter.value : '';

    console.log('Filtering movies:', { genre, country, year });

    // Add fade out effect
    document.querySelectorAll('.movie-card').forEach(card => {
        card.style.opacity = '0.5';
        card.style.pointerEvents = 'none';
    });

    // Simulate filtering delay
    setTimeout(() => {
        document.querySelectorAll('.movie-card').forEach(card => {
            card.style.opacity = '1';
            card.style.pointerEvents = 'auto';
        });
    }, 300);
}

// ===== SEARCH FUNCTIONALITY =====
function searchMovies(query) {
    console.log('Searching for: ' + query);

    if (!query) {
        document.querySelectorAll('.movie-card').forEach(card => {
            card.style.display = 'block';
        });
        return;
    }

    const lowerQuery = query.toLowerCase();
    const searchResults = document.querySelectorAll('.movie-card');
    let foundCount = 0;

    searchResults.forEach(card => {
        const title = card.querySelector('.movie-title').textContent.toLowerCase();
        if (title.includes(lowerQuery)) {
            card.style.display = 'block';
            foundCount++;
        } else {
            card.style.display = 'none';
        }
    });

    console.log(`Found ${foundCount} results for: ${query}`);
}

// ===== PARALLAX EFFECT =====
// Disabled JS parallax to fix scroll lag; CSS background-attachment can be used instead if needed
function setupParallax() {
    /* 
    const hero = document.getElementById('hero');
    if (!hero) return;
    
    let ticking = false;
    window.addEventListener('scroll', () => {
        if (!ticking) {
            window.requestAnimationFrame(() => {
                const scrollPosition = window.pageYOffset;
                const heroOffset = hero.offsetTop;
                const distance = scrollPosition - heroOffset;
                
                if (distance < window.innerHeight && distance > -window.innerHeight) {
                    hero.style.backgroundPosition = `center ${distance * 0.5}px`;
                }
                ticking = false;
            });
            ticking = true;
        }
    });
    */
}

setupParallax();

// ===== BUTTON RIPPLE EFFECT =====
document.querySelectorAll('.btn, .btn-view, .btn-login, .btn-register').forEach(button => {
    button.addEventListener('click', function (e) {
        const ripple = document.createElement('span');
        const rect = this.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        const x = e.clientX - rect.left - size / 2;
        const y = e.clientY - rect.top - size / 2;

        ripple.style.width = ripple.style.height = size + 'px';
        ripple.style.left = x + 'px';
        ripple.style.top = y + 'px';

        this.appendChild(ripple);
    });
});

// ===== LAZY LOADING IMAGES =====
function lazyLoadImages() {
    const images = document.querySelectorAll('img[data-src]');

    if ('IntersectionObserver' in window) {
        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.removeAttribute('data-src');
                    imageObserver.unobserve(img);
                }
            });
        });

        images.forEach(img => imageObserver.observe(img));
    } else {
        // Fallback for older browsers
        images.forEach(img => {
            img.src = img.dataset.src;
            img.removeAttribute('data-src');
        });
    }
}

lazyLoadImages();

// ===== KEYBOARD NAVIGATION =====
document.querySelectorAll('.movie-card, .category-card').forEach(card => {
    card.addEventListener('keypress', (e) => {
        if (e.key === 'Enter') {
            card.click();
        }
    });
});

// ===== DYNAMIC GLOW EFFECT =====
function addGlowEffect() {
    const cards = document.querySelectorAll('.movie-card, .category-card');

    cards.forEach(card => {
        let ticking = false;
        card.addEventListener('mousemove', (e) => {
            if (!ticking) {
                window.requestAnimationFrame(() => {
                    const rect = card.getBoundingClientRect();
                    const x = e.clientX - rect.left;
                    const y = e.clientY - rect.top;

                    card.style.setProperty('--x', x + 'px');
                    card.style.setProperty('--y', y + 'px');
                    ticking = false;
                });
                ticking = true;
            }
        });
    });
}

addGlowEffect();

// ===== VIEWPORT HEIGHT FIX FOR MOBILE =====
function setViewportHeight() {
    const vh = window.innerHeight * 0.01;
    document.documentElement.style.setProperty('--vh', vh + 'px');
}

setViewportHeight();
window.addEventListener('resize', setViewportHeight);

// ===== PERFORMANCE MONITORING =====
if ('PerformanceObserver' in window) {
    const perfObserver = new PerformanceObserver((list) => {
        for (const entry of list.getEntries()) {
            console.log(`${entry.name}: ${entry.duration}ms`);
        }
    });

    perfObserver.observe({ entryTypes: ['measure', 'navigation'] });
}

// ===== MOBILE MENU TOGGLE (IF NEEDED) =====
const hamburger = document.querySelector('.hamburger');
const navMenu = document.querySelector('.nav-menu');

if (hamburger) {
    hamburger.addEventListener('click', () => {
        navMenu.classList.toggle('active');
        hamburger.classList.toggle('active');
    });

    // Close menu when link is clicked
    document.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', () => {
            navMenu.classList.remove('active');
            hamburger.classList.remove('active');
        });
    });
}

// ===== INITIALIZE =====
console.log('MovieZone Cinematic UI Loaded Successfully');

// Add to Favorites
function addToFavorites(movieId) {
    fetch('/api/favorites', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({ movieId: movieId })
    })
        .then(response => response.json())
        .then(data => {
            alert('Added to favorites!');
        })
        .catch(error => console.error('Error:', error));
}

// Remove from Favorites
function removeFromFavorites(movieId) {
    fetch('/api/favorites/' + movieId, {
        method: 'DELETE'
    })
        .then(response => response.json())
        .then(data => {
            alert('Removed from favorites!');
        })
        .catch(error => console.error('Error:', error));
}

// Video Player Controls
function playMovie(movieId) {
    window.location.href = 'player.jsp?id=' + movieId;
}

function pauseVideo() {
    const video = document.querySelector('video');
    if (video) {
        video.pause();
    }
}

function resumeVideo() {
    const video = document.querySelector('video');
    if (video) {
        video.play();
    }
}

// Zcoin Functions
function buyZcoin(amount, price) {
    console.log('Processing purchase: ' + amount + ' Zcoin for ' + price);
    window.location.href = '/payment?amount=' + amount;
}

function bookMovie(movieId, zcoinCost) {
    if (confirm('Book this movie for ' + zcoinCost + ' Zcoin?')) {
        window.location.href = 'cinema.jsp?action=book&id=' + movieId + '&cost=' + zcoinCost;
    }
}

// Rating System
function submitRating(rating, movieId) {
    fetch('/api/ratings', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            movieId: movieId,
            rating: rating
        })
    })
        .then(response => response.json())
        .then(data => {
            alert('Rating submitted!');
        })
        .catch(error => console.error('Error:', error));
}

// Comment Functions
function submitComment(movieId, comment) {
    fetch('/api/comments', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            movieId: movieId,
            comment: comment
        })
    })
        .then(response => response.json())
        .then(data => {
            alert('Comment posted!');
            location.reload();
        })
        .catch(error => console.error('Error:', error));
}

// User Profile Functions
function updateProfile(name, email) {
    fetch('/api/profile', {
        method: 'PUT',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            name: name,
            email: email
        })
    })
        .then(response => response.json())
        .then(data => {
            alert('Profile updated!');
        })
        .catch(error => console.error('Error:', error));
}

// Logout
function logout() {
    if (confirm('Are you sure you want to logout?')) {
        window.location.href = 'logout.jsp';
    }
}

// Lazy Load Images
function lazyLoadImages() {
    const images = document.querySelectorAll('img[data-src]');

    if ('IntersectionObserver' in window) {
        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.getAttribute('data-src');
                    img.removeAttribute('data-src');
                    observer.unobserve(img);
                }
            });
        });

        images.forEach(img => imageObserver.observe(img));
    }
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', function () {
    console.log('MovieZone loaded');
    lazyLoadImages();

    // Add smooth scrolling
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth'
                });
            }
        });
    });
});

// Auto-next Episode for Series
function autoPlayNextEpisode() {
    setTimeout(() => {
        const nextButton = document.querySelector('.btn-next-episode');
        if (nextButton) {
            nextButton.click();
        }
    }, 5000); // 5 second delay before next episode
}

// Session Storage
function saveWatchProgress(movieId, timestamp) {
    sessionStorage.setItem('progress_' + movieId, timestamp);
}

function getWatchProgress(movieId) {
    return sessionStorage.getItem('progress_' + movieId);
}

// Notification System
function showNotification(message, type = 'info') {
    const notification = document.createElement('div');
    notification.className = 'notification notification-' + type;
    notification.textContent = message;
    document.body.appendChild(notification);

    setTimeout(() => {
        notification.remove();
    }, 3000);
}

// Console Log
console.log('MovieZone v1.0 - Loaded successfully');
