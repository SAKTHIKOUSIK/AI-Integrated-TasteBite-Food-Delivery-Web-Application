<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.tap.modules.Restaurant,com.tap.modules.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>TasteBite - Discover Amazing Restaurants</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Inter', sans-serif; }
        body { background: linear-gradient(135deg, #fff5f0 0%, #ffffff 50%, #fff5f0 100%); }

        /* Navbar */
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 10px rgba(255, 107, 0, 0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(255, 107, 0, 0.1);
        }
        .nav-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
        }
        .restaurant-grid a {
         text-decoration: none;
         color: inherit;
         }
        
        .logo { display:flex; align-items:center; gap:0.5rem; color:#ea580c; font-weight:700; font-size:1.25rem; }
        .nav-links { display:flex; gap:2rem; align-items:center; }
        .nav-links a { text-decoration:none; color:#92400e; font-weight:500; transition:color 0.3s ease; }
        .nav-links a:hover, .nav-links a.active { color:#ea580c; font-weight:600; }

        .profile-dropdown { position: relative; display: inline-flex; align-items:center; }
        .profile-icon { width:40px; height:40px; border-radius:50%; background:#ea580c; border:2px solid #ea580c; color:white; font-size:1.2rem; cursor:pointer; display:flex; align-items:center; justify-content:center; transition:all 0.3s ease; }
        .profile-icon:hover { background:#d97706; border-color:#d97706; transform:scale(1.05); }
        .username-hover { margin-left:10px; font-weight:600; color:#333; opacity:0; visibility:hidden; white-space:nowrap; transition:all 0.3s ease; }
        .profile-dropdown:hover .username-hover { opacity:1; visibility:visible; transform:translateX(5px); }
        .dropdown-content { display:none; position:absolute; right:0; top:50px; background:white; min-width:180px; box-shadow:0 8px 16px rgba(0,0,0,0.2); border-radius:8px; overflow:hidden; z-index:2; }
        .dropdown-content a, .dropdown-content p { color:#333; padding:12px 16px; text-decoration:none; display:block; transition:background-color 0.3s; }
        .dropdown-content a:hover { background-color:#f1f1f1; }
        .show { display:block !important; }

        /* Hamburger button */
        .hamburger { display:none; flex-direction:column; justify-content:space-between; width:28px; height:20px; background:transparent; border:none; cursor:pointer; padding:0; }
        .hamburger span { display:block; height:3px; background-color:#ea580c; border-radius:2px; }

        /* Hero */
        .hero { margin-top:64px; padding:2.5rem 1rem; }
        .hero-shell { max-width:1200px; margin:0 auto; background:#ffffff; border-radius:20px; box-shadow:0 10px 30px rgba(234,88,12,0.08); padding:3rem 2.5rem; display:grid; grid-template-columns:1.25fr 1fr; align-items:center; gap:2rem; }
        .hero-left { color:#0f172a; }
        .hero-heading { font-size:clamp(2rem,4.5vw,3.2rem); line-height:1.15; font-weight:800; letter-spacing:-0.5px; margin-bottom:1rem; }
        .accent { color:#ea580c; }
        .title-line { display:block; opacity:0; transform:translateY(16px); animation: fadeSlideUp 800ms ease both; }
        .title-line:nth-child(1){ animation-delay:150ms; }
        .title-line:nth-child(2){ animation-delay:350ms; }
        .title-line:nth-child(3){ animation-delay:550ms; }
        @keyframes fadeSlideUp { from{opacity:0; transform:translateY(16px);} to{opacity:1; transform:translateY(0);} }
        .hero-subtext { color:#4b5563; line-height:1.7; margin-bottom:1.25rem; opacity:0; animation: subtleFadeIn 900ms ease 800ms both; }
        @keyframes subtleFadeIn { from{opacity:0; transform:translateY(6px);} to{opacity:1; transform:translateY(0);} }

        .hero-search { margin-top:0.5rem; display:flex; align-items:center; gap:0.75rem; max-width:520px; background:#fff; border:1.5px solid rgba(234,88,12,0.25); border-radius:999px; padding:0.4rem 0.4rem 0.4rem 2.5rem; position:relative; }
        .hero-search .search-icon { position:absolute; left:12px; top:50%; transform:translateY(-50%); font-size:1rem; color:#ea580c; }
        .hero-search input { flex:1; border:none; outline:none; font-size:1rem; color:#111827; }
        .hero-search button { background:#ea580c; color:#fff; border:none; padding:0.7rem 1.2rem; border-radius:999px; font-weight:600; cursor:pointer; }
        .hero-search button:hover { background:#d14e09; }
        .hero-right { position:relative; min-height:260px; }
        .hero-right img { width:100%; max-width:520px; display:block; border-bottom-right-radius:20px; border-top-left-radius:60px; opacity:0; transform:translateX(20px) scale(0.98); animation:imagePopIn 700ms ease 500ms both; }
        @keyframes imagePopIn { 0%{opacity:0; transform:translateX(20px) scale(0.98);} 100%{opacity:1; transform:translateX(0) scale(1);} }

        /* Featured Restaurants */
        main { max-width:1200px; margin:0 auto; padding:4rem 2rem; }
        .featured h2 { color:#92400e; font-size:2rem; margin-bottom:2rem; text-align:center; }
        .restaurant-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:2rem; max-width:1200px; margin:0 auto; }
        .restaurant-card { background:rgba(255,255,255,0.95); backdrop-filter:blur(10px); border:1px solid rgba(234,88,12,0.1); border-radius:24px; overflow:hidden; box-shadow:0 8px 32px rgba(234,88,12,0.1); transition:all 0.3s ease; cursor:pointer; display:flex; flex-direction:column; height:100%; }
        .restaurant-card:hover { transform:translateY(-8px); box-shadow:0 12px 48px rgba(234,88,12,0.2); }
        .card-image { height:200px; background-size:cover; background-position:center; position:relative; flex-shrink:0; }
        .rating { position:absolute; top:1rem; right:1rem; background:rgba(255,255,255,0.95); color:#ea580c; padding:0.5rem 0.75rem; border-radius:8px; font-weight:600; font-size:0.9rem; backdrop-filter:blur(4px); box-shadow:0 2px 8px rgba(0,0,0,0.1); }
        .card-content { padding:1.5rem; flex-grow:1; display:flex; flex-direction:column; justify-content:space-between; }
        .card-content h3 { color:#92400e; margin-bottom:0.75rem; font-size:1.25rem; font-weight:600; }
        .card-content .address { color:#6b7280; margin-bottom:0.75rem; font-size:0.9rem; line-height:1.4; }
        .card-content .cuisine { color:#92400e; font-size:0.9rem; font-weight:500; margin-top:auto; }
        .card-content .cuisine span { background:rgba(234,88,12,0.1); color:#ea580c; padding:0.2rem 0.5rem; border-radius:12px; font-weight:600; margin:0 0.2rem; }

        /* Footer */
        footer { background:rgba(255,255,255,0.95); backdrop-filter:blur(10px); border-top:1px solid rgba(234,88,12,0.1); padding:4rem 2rem 2rem; margin-top:2rem; }
        .footer-content { max-width:1200px; margin:0 auto; display:grid; grid-template-columns:repeat(auto-fit,minmax(250px,1fr)); gap:2rem; }
        .footer-section h4 { color:#92400e; margin-bottom:1rem; font-size:1.2rem; }
        .footer-section p { color:#6b7280; line-height:1.6; }
        .footer-section a { display:block; color:#ea580c; text-decoration:none; margin-bottom:0.5rem; transition:color 0.3s ease; }
        .footer-section a:hover { color:#dc2626; }
        .social-links { display:flex; gap:1rem; }
        .footer-bottom { max-width:1200px; margin:2rem auto 0; padding-top:2rem; border-top:1px solid rgba(234,88,12,0.1); text-align:center; color:#6b7280; }

        /* Responsive */
        @media(max-width:1024px) { .restaurant-grid { grid-template-columns:repeat(2,1fr); } }
        @media(max-width:768px) {
            .hero-shell { grid-template-columns:1fr; padding:2rem 1.25rem; }
            .hero-right { order:-1; }
            .hero-heading { font-size:2rem; }
            .nav-links { display:none; flex-direction:column; gap:1rem; background:#fff; position:absolute; top:64px; right:0; padding:1rem 2rem; border-radius:0 0 10px 10px; box-shadow:0 4px 12px rgba(0,0,0,0.1); }
            .nav-links.active { display:flex; }
            .restaurant-grid { grid-template-columns:1fr; gap:1.5rem; }
            .card-content { padding:1.25rem; }
            .card-image { height:180px; }
            .hamburger { display:flex; }
        }
        @media(max-width:480px) {
            .nav-content { padding:1rem; }
            .hero { padding:1.25rem 0.75rem; }
            main { padding:2rem 1rem; }
        }
    </style>
</head>
<body>
<%
    User loggedInUser = (User) session.getAttribute("user");
%>

<nav class="navbar">
    <div class="nav-content">
        <div class="logo">
            <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M3 15c0 4 4 6 9 6s9-2 9-6H3z"></path>
                <path d="M8 4c1 0 1.5 1 1.5 2s-0.5 2-1.5 2"></path>
                <path d="M12 4c1 0 1.5 1 1.5 2s-0.5 2-1.5 2"></path>
                <path d="M16 4c1 0 1.5 1 1.5 2s-0.5 2-1.5 2"></path>
            </svg>
            <span>TasteBite</span>
        </div>

        <button class="hamburger" onclick="toggleMenu()">
            <span></span>
            <span></span>
            <span></span>
        </button>

        <div class="nav-links">
            <a href="#" class="active">Home</a>
            <a href="#featured">Restaurants</a>
            <a href="nutrition-analysis.jsp">AI NutriTracer</a>
            <a href="#about">About</a>
            <div class="profile-dropdown">
                <button class="profile-icon" onclick="toggleDropdown()">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                        <circle cx="12" cy="7" r="4"></circle>
                    </svg>
                </button>

                <% if (loggedInUser != null) { %>
                    <span class="username-hover"><%= loggedInUser.getUsername() %></span>
                <% } %>

                <div id="profileDropdown" class="dropdown-content">
                    <% if (loggedInUser == null) { %>
                        <a href="login.html">Sign In</a>
                    <% } else { %>
                        <p>👋 Hello, <%= loggedInUser.getUsername() %></p>
                        <a href="logout">Sign Out</a>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</nav>

<header class="hero">
    <div class="hero-shell">
        <div class="hero-left">
            <h1 class="hero-heading">
                <span class="title-line">Hungry? Let’s Deliver</span>
                <span class="title-line">Happiness to Your</span>
                <span class="title-line"><span class="accent">Doorstep!</span></span>
            </h1>
            <p class="hero-subtext">
                Explore a world of flavors from the best restaurants in your city.
                Whether you're craving something new or your favorite comfort food,
                we've got you covered with quick and easy delivery.
            </p>

            <form action="restaurant" method="get" class="hero-search">
                <span class="search-icon" aria-hidden="true">🔎</span>
                <input type="text" name="query" placeholder="Search for restaurants |" aria-label="Search food or restaurants" />
                <button type="submit">Search</button>
            </form>
        </div>

        <div class="hero-right">
            <img src="https://images.unsplash.com/photo-1453831210728-695502f9f795?q=80&w=1200&auto=format&fit=crop" alt="Brunch spread with various dishes"/>
        </div>
    </div>
</header>

<main>
    <section class="featured" id="featured">
        <h2>Featured Restaurants</h2>
        <div class="restaurant-grid">
            <%
                List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
                if (restaurants != null) {
                    for (Restaurant restaurant : restaurants) {
            %>
                <a href="menu?restaurantID=<%= restaurant.getRestaurantId() %>">
                    <article class="restaurant-card">
                        <div class="card-image" style="background-image: url('<%= restaurant.getImagePath() %>')">
                            <span class="rating"><%= restaurant.getRating() %></span>
                        </div>
                        <div class="card-content">
                            <h3><%= restaurant.getName() %></h3>
                            <p class="address"><%= restaurant.getAddress() %></p>
                            <p class="cuisine">Cuisine types: <span><%= restaurant.getCuisineType() %></span></p>
                        </div>
                    </article>
                </a>
            <%
                    }
                }
            %>
        </div>
    </section>
</main>

<footer>
    <div class="footer-content">
        <div class="footer-section">
            <h4 id="about">About TasteBite</h4>
            <p>Discover the best restaurants in your area with TasteBite.</p>
        </div>
        <div class="footer-section">
            <h4>Quick Links</h4>
            <a href="#">About Us</a>
            <a href="#">Contact</a>
            <a href="#">Privacy Policy</a>
            <a href="#">Terms of Service</a>
        </div>
        <div class="footer-section">
            <h4>Social</h4>
            <div class="social-links">
                <a href="#">Facebook</a>
                <a href="#">Instagram</a>
                <a href="#">Twitter</a>
            </div>
        </div>
    </div>
    <div class="footer-bottom">
        &copy; 2025 TasteBite. All rights reserved.
    </div>
</footer>

<script>
    function toggleMenu() {
        document.querySelector('.nav-links').classList.toggle('active');
    }
    function toggleDropdown() {
        document.getElementById("profileDropdown").classList.toggle("show");
    }
    window.onclick = function(event) {
        if (!event.target.matches('.profile-icon')) {
            var dropdowns = document.getElementsByClassName("dropdown-content");
            for (var i = 0; i < dropdowns.length; i++) {
                var openDropdown = dropdowns[i];
                if (openDropdown.classList.contains('show')) {
                    openDropdown.classList.remove('show');
                }
            }
        }
    }
</script>

<script>
      (function () {
        if (!window.chatbase || window.chatbase("getState") !== "initialized") {
          window.chatbase = (...arguments) => {
            if (!window.chatbase.q) {
              window.chatbase.q = [];
            }
            window.chatbase.q.push(arguments);
          };
          window.chatbase = new Proxy(window.chatbase, {
            get(target, prop) {
              if (prop === "q") {
                return target.q;
              }
              return (...args) => target(prop, ...args);
            },
          });
        }
        const onLoad = function () {
          const script = document.createElement("script");
          script.src = "https://www.chatbase.co/embed.min.js";
          script.id = "KNLeSVwOEGe-KeIKuWUmS"; // your chatbot ID
          script.domain = "www.chatbase.co";
          document.body.appendChild(script);
        };
        if (document.readyState === "complete") {
          onLoad();
        } else {
          window.addEventListener("load", onLoad);
        }
      })();
    </script>

</body>
</html>
