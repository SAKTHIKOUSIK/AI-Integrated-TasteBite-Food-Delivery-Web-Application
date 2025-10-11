<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.modules.User" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Checkout - TasteBite</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link
      href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
      rel="stylesheet"
    />
    <style>
    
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
    
    
    
      /* ---------- GLOBAL STYLES ---------- */
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Inter", sans-serif;
      }

      body {
        min-height: 100vh;
        background: linear-gradient(135deg, #fff5f0 0%, #ffffff 50%, #fff5f0 100%);
      }

      /* ---------- NAVBAR (UNCHANGED) ---------- */
      .navbar {
        background: white;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        position: fixed;
        width: 100%;
        top: 0;
        z-index: 1000;
      }

      .nav-content {
        max-width: 1200px;
        margin: 0 auto;
        padding: 1rem 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
      }

      .logo {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        color: #ea580c;
        font-weight: 700;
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

      .nav-links a:hover,
      .nav-links a.active {
        color: #ea580c;
      }

      /* ---------- PROFILE DROPDOWN ---------- */
      .profile-dropdown {
        position: relative;
        display: inline-flex;
        align-items: center;
      }

      .profile-icon {
        background: #ea580c;
        border: 2px solid #ea580c;
        color: white;
        font-size: 1.2rem;
        cursor: pointer;
        padding: 8px;
        border-radius: 50%;
        width: 40px;
        height: 40px;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.3s ease;
      }

      .profile-icon:hover {
        background-color: #d97706;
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
        background-color: white;
        min-width: 180px;
        box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
        z-index: 1;
        border-radius: 8px;
        overflow: hidden;
      }

      .dropdown-content a,
      .dropdown-content p {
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
        display: block;
      }

      /* ---------- MAIN CHECKOUT SECTION ---------- */
      .main-wrapper {
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        min-height: 70vh;
        margin-top: 120px;
        margin-bottom: 40px;
      }

      .checkout-card {
        background: rgba(255, 255, 255, 0.95);
        border-radius: 20px;
        box-shadow: 0 8px 32px rgba(147, 51, 234, 0.08);
        padding: 2.5rem;
        max-width: 450px;
        width: 100%;
        text-align: center;
      }

      .checkout-card h1 {
        color: #ea580c;
        font-size: 2rem;
        margin-bottom: 1.5rem;
      }

      .form-group {
        text-align: left;
        margin-bottom: 1.5rem;
      }

      .form-group label {
        font-weight: 600;
        color: #ea580c;
        margin-bottom: 0.5rem;
        display: block;
      }

      .form-group input {
        width: 100%;
        padding: 0.75rem;
        border: 1.5px solid #e5e7eb;
        border-radius: 10px;
        font-size: 1rem;
        color: #92400e;
        transition: 0.3s;
      }

      .form-group input:focus {
        border-color: #ea580c;
        box-shadow: 0 0 0 2px rgba(234, 88, 12, 0.1);
        outline: none;
      }

      .payment-section {
        text-align: left;
        margin-top: 1rem;
      }

      .payment-option {
        display: flex;
        align-items: center;
        gap: 0.75rem;
        border: 1.5px solid #e5e7eb;
        border-radius: 10px;
        padding: 0.75rem 1rem;
        margin-bottom: 0.75rem;
        cursor: pointer;
        transition: all 0.3s ease;
      }

      .payment-option:hover {
        background: #fff5f0;
        border-color: #ea580c;
      }

      .payment-option i {
        font-size: 1.5rem;
        color: #ea580c;
        width: 30px;
      }

      .payment-option input {
        display: none;
      }

      .payment-option input:checked + label {
        border-color: #ea580c;
        background: #fff5f0;
      }

      .checkout-btn {
        width: 100%;
        padding: 1rem;
        background: linear-gradient(135deg, #ea580c 0%, #d97706 100%);
        color: white;
        border: none;
        border-radius: 12px;
        font-weight: 600;
        font-size: 1.1rem;
        cursor: pointer;
        margin-top: 1rem;
        transition: 0.3s;
      }

      .checkout-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(234, 88, 12, 0.18);
      }

      /* ---------- FOOTER (UNCHANGED) ---------- */
      .main-footer {
        background: white;
        padding: 4rem 2rem 2rem;
        margin-top: 4rem;
        box-shadow: 0 -2px 4px rgba(0, 0, 0, 0.1);
      }

      .footer-content {
        max-width: 1200px;
        margin: 0 auto;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 2rem;
      }

      .footer-section h4 {
        color: #ea580c;
        margin-bottom: 1rem;
      }

      .footer-section a {
        display: block;
        color: #6b7280;
        text-decoration: none;
        margin-bottom: 0.5rem;
        transition: color 0.3s ease;
      }

      .footer-section a:hover {
        color: #ea580c;
      }

      .footer-bottom {
        text-align: center;
        margin-top: 2rem;
        border-top: 1px solid #e5e7eb;
        padding-top: 1rem;
        color: #6b7280;
      }

      @media (max-width: 600px) {
        .checkout-card {
          padding: 1.5rem;
          width: 95%;
        }
      }
    </style>
  </head>
  <body>
    <!-- Navbar -->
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

    <!-- Checkout Section -->
    <div class="main-wrapper">
      <div class="checkout-card">
        <h1>Checkout</h1>
        <form action="callingCheckoutServlet" method="post">
          <div class="form-group">
            <label for="address"><i class="fa-solid fa-location-dot"></i> Delivery Address</label>
            <input type="text" id="address" name="address" placeholder="Enter your delivery address" required>
          </div>

          <div class="payment-section">
            <label><i class="fa-solid fa-money-check-dollar"></i> Payment Method</label>
            <div class="payment-option">
              <input type="radio" id="cod" name="paymentMode" value="CashOnDelivery" required>
              <label for="cod"><i class="fa-solid fa-hand-holding-dollar"></i> Cash on Delivery</label>
            </div>
            <div class="payment-option">
              <input type="radio" id="upi" name="paymentMode" value="UPI">
              <label for="upi"><i class="fa-brands fa-google-pay"></i> UPI</label>
            </div>
            <div class="payment-option">
              <input type="radio" id="credit" name="paymentMode" value="CreditCard">
              <label for="credit"><i class="fa-solid fa-credit-card"></i> Credit Card</label>
            </div>
            <div class="payment-option">
              <input type="radio" id="debit" name="paymentMode" value="DebitCard">
              <label for="debit"><i class="fa-regular fa-credit-card"></i> Debit Card</label>
            </div>
            <div class="payment-option">
              <input type="radio" id="netbank" name="paymentMode" value="NetBanking">
              <label for="netbank"><i class="fa-solid fa-building-columns"></i> Net Banking</label>
            </div>
            <div class="payment-option">
              <input type="radio" id="wallet" name="paymentMode" value="Wallets">
              <label for="wallet"><i class="fa-solid fa-wallet"></i> Wallets</label>
            </div>
          </div>

          <button type="submit" class="checkout-btn">Place Order</button>
        </form>
      </div>
    </div>

    <!-- Footer -->
    <footer class="main-footer">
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
