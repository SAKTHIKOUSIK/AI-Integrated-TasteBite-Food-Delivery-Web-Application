<%@ page import="java.util.*, com.tap.DAOimpl.MenuDAOimpl, com.tap.modules.Menu, com.tap.modules.CartItem, com.tap.DAOimpl.Cart" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.tap.modules.User" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Cart - TasteBite</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        body {
            font-family: 'Inter', sans-serif;
            margin: 0;
            background-color: #fafafa;
            color: #333;
        }

        /* ✅ Navbar Styles */
        .navbar {
            background: #fff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
            padding: 0.8rem 1.5rem;
        }
        .nav-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
        }
        .logo {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 700;
            color: #ea580c;
            font-size: 1.25rem;
        }
        .nav-links {
            display: flex;
            gap: 2rem;
            align-items: center;
        }
        .nav-links a {
            text-decoration: none;
            color: #92400e;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        .nav-links a:hover, .nav-links a.active {
            color: #ea580c;
            font-weight: 600;
        }

        /* ✅ Profile Dropdown */
        .profile-dropdown {
            position: relative;
            display: inline-flex;
            align-items: center;
        }
        .profile-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #ea580c;
            border: 2px solid #ea580c;
            color: white;
            font-size: 1.2rem;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
        }
        .profile-icon:hover {
            background: #d97706;
            border-color: #d97706;
            transform: scale(1.05);
        }
        .username-hover {
            margin-left: 10px;
            font-weight: 600;
            color: #333;
            opacity: 0;
            visibility: hidden;
            white-space: nowrap;
            transition: all 0.3s ease;
        }
        .profile-dropdown:hover .username-hover {
            opacity: 1;
            visibility: visible;
            transform: translateX(5px);
        }
        .dropdown-content {
            display: none;
            position: absolute;
            right: 0;
            top: 50px;
            background: white;
            min-width: 180px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
            border-radius: 8px;
            overflow: hidden;
            z-index: 10;
        }
        .dropdown-content a, .dropdown-content p {
            color: #333;
            padding: 12px 16px;
            text-decoration: none;
            display: block;
            transition: background-color 0.3s;
        }
        .dropdown-content a:hover {
            background-color: #f1f1f1;
        }
        .show {
            display: block !important;
        }

        /* ✅ Hamburger Menu */
        .hamburger {
            display: none;
            flex-direction: column;
            justify-content: space-between;
            width: 28px;
            height: 20px;
            background: transparent;
            border: none;
            cursor: pointer;
        }
        .hamburger span {
            display: block;
            height: 3px;
            background-color: #ea580c;
            border-radius: 2px;
        }

        /* ✅ Responsive Navbar */
        @media(max-width: 768px) {
            .nav-links {
                display: none;
                flex-direction: column;
                gap: 1rem;
                background: #fff;
                position: absolute;
                top: 64px;
                right: 0;
                padding: 1rem 2rem;
                border-radius: 0 0 10px 10px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }
            .nav-links.active {
                display: flex;
            }
            .hamburger {
                display: flex;
            }
        }

        /* ✅ Cart Styles */
        .cart-container {
            max-width: 900px;
            margin: 2rem auto;
            background: #fff;
            border-radius: 10px;
            padding: 2rem;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .cart-header h1 {
            color: #ea580c;
            margin-bottom: 0.2rem;
        }
        .cart-items {
            margin-top: 1.5rem;
        }
        .cart-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            padding: 1rem 0;
            border-bottom: 1px solid #eee;
            flex-wrap: wrap;
        }
        .cart-item img {
            width: 90px;
            height: 90px;
            border-radius: 8px;
            object-fit: cover;
        }
        .item-details {
            flex: 1;
            min-width: 160px;
        }
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .qty-btn {
            background: #ea580c;
            color: #fff;
            border: none;
            border-radius: 4px;
            padding: 5px 10px;
            cursor: pointer;
        }
        .qty-btn:disabled {
            background: #ccc;
            cursor: not-allowed;
        }
        .remove-btn {
            background: transparent;
            border: none;
            font-size: 1.5rem;
            color: #d33;
            cursor: pointer;
        }
        .price {
            font-weight: 600;
            min-width: 60px;
        }
        .cart-footer {
            border-top: 2px solid #f1f1f1;
            margin-top: 1.5rem;
            padding-top: 1rem;
        }
        .cart-footer div {
            display: flex;
            justify-content: space-between;
            margin: 0.5rem 0;
        }
        .checkout-btn, .continue-shopping {
            background: #ea580c;
            color: white;
            border: none;
            padding: 0.8rem 1.2rem;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
            margin-top: 1rem;
            font-weight: 600;
        }
        .continue-shopping {
            background: #d97706;
        }

        /* ✅ Footer */
        .main-footer {
            background: #fff;
            padding: 2rem 1.5rem;
            margin-top: 2rem;
            border-top: 1px solid #eee;
            text-align: center;
        }
        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }
        .footer-section h4 {
            color: #ea580c;
        }
        .footer-section a {
            display: block;
            color: #555;
            text-decoration: none;
            margin: 4px 0;
        }
        .footer-bottom {
            margin-top: 1rem;
            color: #777;
            font-size: 0.9rem;
        }

        /* ✅ Cart Responsive Fix */
        @media (max-width: 600px) {
            .cart-container {
                padding: 1rem;
            }
            .cart-item {
                flex-direction: column;
                align-items: flex-start;
            }
            .cart-item img {
                width: 100%;
                height: 180px;
            }
            .quantity-controls {
                margin-top: 0.5rem;
            }
            .price {
                align-self: flex-end;
                margin-top: 0.5rem;
            }
        }
    </style>
</head>
<body>
<%
    User loggedInUser = (User) session.getAttribute("user");
%>

<!-- ✅ Navbar -->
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
            <a href="restaurant">Restaurants</a>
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

<!-- ✅ Cart Section -->
<div class="cart-container">
    <%
        Cart cart = (Cart) session.getAttribute("cart");
        MenuDAOimpl menuImp = new MenuDAOimpl();
        int itemCount = (cart != null) ? cart.getItem().size() : 0;
    %>

    <header class="cart-header">
        <h1>Your Cart</h1>
        <p><%= itemCount %> items in cart</p>
    </header>

    <main class="cart-items">
        <%
            if (cart != null && !cart.getItem().values().isEmpty()) {
                for (CartItem item : cart.getItem().values()) {
                    Menu menuData = menuImp.getMenu(item.getId());
        %>
        <div class="cart-item">
            <img src="<%= menuData.getImagePath() %>" alt="<%= menuData.getItemName() %>">
            <div class="item-details">
                <h3><%= menuData.getItemName() %></h3>
                <p><%= menuData.getDescription() %></p>
            </div>
            <div class="quantity-controls">
                <form action="callCartServlet" method="post" style="display:inline">
                    <input type="hidden" name="itemId" value="<%= item.getId() %>">
                    <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                    <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                    <input type="hidden" name="action" value="updateItem">
                    <button type="submit" class="qty-btn" <%= (item.getQuantity() == 1) ? "disabled" : "" %>>-</button>
                </form>
                <span><%= item.getQuantity() %></span>
                <form action="callCartServlet" method="post" style="display:inline">
                    <input type="hidden" name="itemId" value="<%= item.getId() %>">
                    <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                    <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                    <input type="hidden" name="action" value="updateItem">
                    <button type="submit" class="qty-btn">+</button>
                </form>
            </div>
            <div class="price">₹<%= item.getPrice() * item.getQuantity() %></div>
            <form action="callCartServlet" method="post" style="display:inline">
                <input type="hidden" name="itemId" value="<%= item.getId() %>">
                <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                <input type="hidden" name="action" value="removeItem">
                <button type="submit" class="remove-btn">×</button>
            </form>
        </div>
        <% } %>
    </main>

    <footer class="cart-footer">
        <div class="subtotal">
            <span>Subtotal</span>
            <span>₹<%= cart.getGrantPrice() %></span>
        </div>
        <div class="delivery-fee">
            <span>Delivery Fee</span>
            <span>₹40</span>
        </div>
        <div class="taxes">
            <span>Taxes</span>
            <span>₹<%= (cart.getGrantPrice() * 0.05) %></span>
        </div>
        <div class="total">
            <span>Total</span>
            <span>₹<%= cart.getGrantPrice() + 40 + (cart.getGrantPrice() * 0.05) %></span>
        </div>
        <form action="Checkout.jsp" method="post">
            <button type="submit" class="checkout-btn">Proceed to Checkout</button>
        </form>
        <a href="<%= request.getContextPath() %>/menu?restaurantID=<%= session.getAttribute("restaurantId") %>">
            <button type="button" class="continue-shopping">Add More Item</button>
        </a>
    </footer>

    <%
        } else {
    %>
        <p>Your cart is empty</p>
        <a href="<%= request.getContextPath() %>/menu?restaurantID=<%= session.getAttribute("restaurantId") %>">
            <button type="button" class="continue-shopping">Add Items</button>
        </a>
    <%
        }
    %>
</div>

<!-- ✅ Footer -->
<footer class="main-footer">
    <div class="footer-content">
        <div class="footer-section">
            <h4>About TasteBite</h4>
            <p>Discover the best restaurants in your area with <br> TasteBite.</p>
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
