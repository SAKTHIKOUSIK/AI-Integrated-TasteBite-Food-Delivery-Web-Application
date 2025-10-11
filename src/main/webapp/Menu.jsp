<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.tap.modules.Menu,com.tap.modules.User,com.tap.modules.Restaurant" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= ((Restaurant)request.getAttribute("restaurant")).getName() %> - Menu | TasteBite</title>
    <link rel="stylesheet" href="Menu.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- ✅ Navbar Styles -->
    <style>
    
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
        
        
        /* Responsive */
        @media(max-width:1024px) { .restaurant-grid { grid-template-columns:repeat(2,1fr); } }
        @media(max-width:768px) {
            
            .nav-links { display:none; flex-direction:column; gap:1rem; background:#fff; position:absolute; top:64px; right:0; padding:1rem 2rem; border-radius:0 0 10px 10px; box-shadow:0 4px 12px rgba(0,0,0,0.1); }
            .nav-links.active { display:flex; }
            .hamburger { display:flex; }
        }
        @media(max-width:480px) {
            .nav-content { padding:1rem; }
        }
      
    
    
    </style>
</head>
<body>
<%
    User loggedInUser = (User) session.getAttribute("user");
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<Menu> menus = (List<Menu>) request.getAttribute("menus");
%>

<!-- ✅ OLD Navbar -->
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
            <a href="restaurant" >Home</a>
            <a href="restaurant" class="active">Restaurants</a>
            <a href="nutrition-analysis.jsp">AI NutriTracer</a>
            <a href="restaurant">About</a>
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


<!-- ✅ Restaurant Header with FIXED Background -->
<header class="restaurant-header"
        style="background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)),
               url('https://images.pexels.com/photos/2290070/pexels-photo-2290070.jpeg');
               background-size: cover;
               background-position: center;">
    <div class="header-content">
        <h1><%= restaurant.getName() %></h1>
        <p><%= restaurant.getCuisineType() %></p>
        <div class="restaurant-info">
            <span>⭐ <%= restaurant.getRating() %></span>
            <span>🕒 ETA: <%= restaurant.getEta() %> mins</span>
            <span>📍 <%= restaurant.getAddress() %></span>
        </div>
    </div>
</header>

<!-- ✅ Menu Items -->
<main class="menu-container">
    <section class="menu-section">
        <h2>Signature Dishes</h2>
        <div class="menu-items">
            <% for(Menu menu : menus) { %>
            <div class="menu-item">
                <div class="item-image-container">
                    <img src="<%=menu.getImagePath()%>" alt="<%=menu.getItemName()%>">
                    <div class="item-rating">⭐ <%=menu.getRatings()%></div>
                </div>
                <div class="item-details">
                    <h3><%=menu.getItemName()%></h3>
                    <p><%=menu.getDescription()%></p>
                    <div class="item-footer">
                        <span class="price">₹<%=menu.getPrice()%></span>
                        
                        <form action="callCartServlet" method="post">
                          <input type="hidden" name="menuId" value="<%= menu.getMenuId() %>">
                          <input type="hidden" name="quantity" value="1">
                          <input type="hidden" name="restaurantId" value="<%= menu.getRestaurantId() %>">
                          <input type="hidden" name="action" value="addItem">
                          <button class="order-btn" type="submit">Add to Cart</button>
                        </form>                    
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </section>
</main>



<!-- ✅ Footer -->
<footer>
    <div class="footer-content">
        <div class="footer-section">
            <h4>About TasteBite</h4>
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
            <h4>Connect With Us</h4>
            <div class="social-links">
                <a href="#">Facebook</a>
                <a href="#">Twitter</a>
                <a href="#">Instagram</a>
            </div>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; 2025 TasteBite. All rights reserved.</p>
    </div>
</footer>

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
