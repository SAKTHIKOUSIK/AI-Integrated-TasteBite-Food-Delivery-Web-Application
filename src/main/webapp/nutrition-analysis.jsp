<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.tap.modules.Restaurant,com.tap.modules.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>TasteBite - AI Nutrition Analysis</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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

        /* Hero Section */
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

        .hero-right { position:relative; min-height:260px; }
        .hero-right img { width:100%; max-width:520px; display:block; border-bottom-right-radius:20px; border-top-left-radius:60px; opacity:0; transform:translateX(20px) scale(0.98); animation:imagePopIn 700ms ease 500ms both; }
        @keyframes imagePopIn { 0%{opacity:0; transform:translateX(20px) scale(0.98);} 100%{opacity:1; transform:translateX(0) scale(1);} }

        /* Upload Section */
        .upload-section {
            display: flex;
            flex-direction: column;
            gap: 20px;
            align-items: center;
            margin: 2rem 0;
        }

        .upload-area {
            background: rgba(255, 255, 255, 0.95);
            border: 3px dashed #ea580c;
            border-radius: 20px;
            padding: 40px;
            width: 100%;
            max-width: 500px;
            transition: all 0.3s ease;
            cursor: pointer;
            backdrop-filter: blur(10px);
            position: relative;
        }

        .upload-area:hover {
            border-color: #d97706;
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(234, 88, 12, 0.1);
        }

        .upload-area.dragover {
            border-color: #f59e0b;
            background: rgba(245, 158, 11, 0.1);
        }

        .upload-content {
            text-align: center;
        }

        .upload-icon {
            font-size: 3rem;
            color: #ea580c;
            margin-bottom: 20px;
            display: block;
        }

        .upload-content h3 {
            font-size: 1.5rem;
            font-weight: 600;
            color: #92400e;
            margin-bottom: 10px;
        }

        .upload-content p {
            color: #6b7280;
            margin-bottom: 20px;
        }

        .upload-btn {
            background: linear-gradient(45deg, #ea580c, #d97706);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .upload-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(234, 88, 12, 0.3);
        }

        .camera-section {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 15px;
        }

        .camera-btn {
            background: linear-gradient(45deg, #f59e0b, #ea580c);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .camera-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(245, 158, 11, 0.3);
        }

        .camera-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        /* Camera Modal */
        .camera-modal {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.9);
            z-index: 1000;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .camera-container {
            position: relative;
            width: 90%;
            max-width: 500px;
            aspect-ratio: 4/3;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .camera-video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .camera-controls {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 20px;
            align-items: center;
        }

        .capture-btn {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            border: 4px solid white;
            background: rgba(255, 255, 255, 0.2);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
        }

        .capture-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: scale(1.1);
        }

        .capture-btn i {
            font-size: 2rem;
            color: white;
        }

        .close-camera-btn {
            background: rgba(234, 88, 12, 0.8);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            backdrop-filter: blur(10px);
        }

        .close-camera-btn:hover {
            background: rgba(234, 88, 12, 1);
        }

        /* Results Section */
        .results-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            margin: 40px 0;
            backdrop-filter: blur(10px);
            box-shadow: 0 20px 40px rgba(234, 88, 12, 0.1);
        }

        .results-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .results-header h2 {
            font-size: 2rem;
            font-weight: 700;
            color: #92400e;
        }

        .close-results {
            background: none;
            border: none;
            font-size: 1.5rem;
            color: #6b7280;
            cursor: pointer;
            padding: 10px;
            border-radius: 50%;
            transition: all 0.3s ease;
        }

        .close-results:hover {
            background: #f0f0f0;
            color: #333;
        }

        .image-preview {
            text-align: center;
            margin-bottom: 30px;
        }

        .image-preview img {
            max-width: 100%;
            max-height: 300px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .nutrition-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .nutrition-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            border-left: 5px solid;
        }

        .nutrition-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }

        .nutrition-card.protein {
            border-left-color: #ea580c;
        }

        .nutrition-card.carbs {
            border-left-color: #f59e0b;
        }

        .nutrition-card.fat {
            border-left-color: #d97706;
        }

        .nutrition-card.calories {
            border-left-color: #dc2626;
        }

        .card-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }

        .nutrition-card.protein .card-icon {
            color: #ea580c;
        }

        .nutrition-card.carbs .card-icon {
            color: #f59e0b;
        }

        .nutrition-card.fat .card-icon {
            color: #d97706;
        }

        .nutrition-card.calories .card-icon {
            color: #dc2626;
        }

        .card-content h3 {
            font-size: 1.2rem;
            font-weight: 600;
            color: #92400e;
            margin-bottom: 10px;
        }

        .value {
            font-size: 2rem;
            font-weight: 700;
            color: #333;
        }

        /* Loading Indicator */
        .loading {
            text-align: center;
            padding: 40px;
        }

        .spinner {
            width: 50px;
            height: 50px;
            border: 4px solid #f3f3f3;
            border-top: 4px solid #ea580c;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 20px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .loading p {
            color: #6b7280;
            font-size: 1.1rem;
        }

        /* Features Section */
        .features {
            padding: 80px 0;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }

        .feature-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.15);
        }

        .feature-icon {
            font-size: 3rem;
            color: #ea580c;
            margin-bottom: 20px;
        }

        .feature-card h3 {
            font-size: 1.5rem;
            font-weight: 600;
            color: #92400e;
            margin-bottom: 15px;
        }

        .feature-card p {
            color: rgba(146, 64, 14, 0.8);
            line-height: 1.6;
        }

        /* Food Items List */
        .food-items-list {
            margin-top: 30px;
            padding: 20px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            backdrop-filter: blur(10px);
        }

        .food-items-list h3 {
            color: #92400e;
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 20px;
            text-align: center;
        }

        .food-items-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 15px;
        }

        .food-item {
            background: white;
            border-radius: 10px;
            padding: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.5s ease-out;
            animation-fill-mode: both;
        }

        .food-item-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #f0f0f0;
        }

        .food-item-header h4 {
            color: #92400e;
            font-size: 1.1rem;
            font-weight: 600;
            margin: 0;
        }

        .quantity {
            background: #ea580c;
            color: white;
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 0.8rem;
            font-weight: 500;
        }

        .food-item-nutrition {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 8px;
        }

        .nutrition-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.9rem;
        }

        .nutrition-item .label {
            color: #6b7280;
            font-weight: 500;
        }

        .nutrition-item .value {
            color: #333;
            font-weight: 600;
        }

        /* Notification */
        .notification {
            position: fixed;
            top: 20px;
            right: 20px;
            padding: 15px 20px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            z-index: 1000;
            animation: slideInRight 0.3s ease-out;
            max-width: 300px;
        }

        .notification.error {
            background: #dc2626;
            color: white;
        }

        .notification.info {
            background: #ea580c;
            color: white;
        }

        .notification-content {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        @keyframes slideInRight {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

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
        @media(max-width:1024px) { .nutrition-cards { grid-template-columns:repeat(2,1fr); } }
        @media(max-width:768px) {
            .hero-shell { grid-template-columns:1fr; padding:2rem 1.25rem; }
            .hero-right { order:-1; }
            .hero-heading { font-size:2rem; }
            .nav-links { display:none; flex-direction:column; gap:1rem; background:#fff; position:absolute; top:64px; right:0; padding:1rem 2rem; border-radius:0 0 10px 10px; box-shadow:0 4px 12px rgba(0,0,0,0.1); }
            .nav-links.active { display:flex; }
            .nutrition-cards { grid-template-columns:1fr; }
            .food-items-grid { grid-template-columns:1fr; }
            .food-item-nutrition { grid-template-columns:1fr; }
            .camera-container { width:95%; }
            .camera-controls { bottom:10px; }
            .capture-btn { width:70px; height:70px; }
            .capture-btn i { font-size:1.5rem; }
            .hamburger { display:flex; }
        }
        @media(max-width:480px) {
            .nav-content { padding:1rem; }
            .hero { padding:1.25rem 0.75rem; }
            .upload-area { padding:20px 15px; }
            .upload-content h3 { font-size:1.2rem; }
            .results-section { padding:20px; }
            .results-header h2 { font-size:1.5rem; }
            .notification { right:10px; left:10px; max-width:none; }
        }

        /* Animation Classes */
        .fade-in { animation: fadeIn 0.5s ease-in-out; }
        @keyframes fadeIn { from{opacity:0; transform:translateY(20px);} to{opacity:1; transform:translateY(0);} }
        .slide-up { animation: slideUp 0.5s ease-out; }
        @keyframes slideUp { from{opacity:0; transform:translateY(50px);} to{opacity:1; transform:translateY(0);} }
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
            <a href="restaurant">Home</a>
            <a href="restaurant">Restaurants</a>
            <a href="#" class="active">AI NutriTracer</a>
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

<header class="hero">
    <div class="hero-shell">
        <div class="hero-left">
            <h1 class="hero-heading">
                <span class="title-line">Analyze Your Meals with</span>
                <span class="title-line"><span class="accent">AI Precision</span></span>
            </h1>
            <p class="hero-subtext">
                Upload a photo of your meal and get instant macronutrient analysis. 
                Track protein, carbs, and fat with cutting-edge AI technology.
            </p>
        </div>

        <div class="hero-right">
            <img src="https://images.unsplash.com/photo-1498837167922-ddd27525d352?q=80&w=1200&auto=format&fit=crop" alt="Nutrition analysis with AI"/>
        </div>
    </div>
</header>

<main>
    <!-- Upload Section -->
    <div class="upload-section">
        <div class="upload-area" id="uploadArea">
            <div class="upload-content">
                <i class="fas fa-camera upload-icon"></i>
                <h3>Upload or Capture Your Meal</h3>
                <p>Drag & drop an image or click to select</p>
                <button class="upload-btn" id="uploadBtn">
                    <i class="fas fa-plus"></i>
                    Choose Image
                </button>
                <input 
                    type="file" 
                    id="fileInput"
                    accept="image/*" 
                    style="display: none;"
                />
            </div>
        </div>
        
        <div class="camera-section">
            <button class="camera-btn" id="cameraBtn">
                <i class="fas fa-camera"></i>
                <span id="cameraBtnText">Open Camera</span>
            </button>
        </div>

        <!-- Camera Modal -->
        <div class="camera-modal" id="cameraModal" style="display: none;">
            <div class="camera-container">
                <video id="cameraVideo" class="camera-video" autoplay muted playsinline></video>
                <div class="camera-controls">
                    <button class="capture-btn" id="captureBtn">
                        <i class="fas fa-camera"></i>
                    </button>
                    <button class="close-camera-btn" id="closeCameraBtn">
                        Close
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Results Section -->
    <section class="results-section fade-in" id="resultsSection" style="display: none;">
        <div class="results-header">
            <h2>Nutrition Analysis</h2>
            <button class="close-results" id="closeResults">
                <i class="fas fa-times"></i>
            </button>
        </div>
        
        <div class="image-preview" id="imagePreview" style="display: none;">
            <img id="previewImage" alt="Uploaded meal" />
        </div>
        
        <div class="loading" id="loadingIndicator" style="display: none;">
            <div class="spinner"></div>
            <p>Analyzing your meal...</p>
        </div>

        <div id="nutritionResults" style="display: none;">
            <div class="nutrition-cards" id="nutritionCards">
                <!-- Nutrition cards will be populated here -->
            </div>
            
            <div class="food-items-list" id="foodItemsList" style="display: none;">
                <h3>Detected Food Items</h3>
                <div class="food-items-grid" id="foodItemsGrid">
                    <!-- Food items will be populated here -->
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features">
        <div class="container">
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-bolt"></i>
                    </div>
                    <h3>Instant Analysis</h3>
                    <p>Get macronutrient breakdown in seconds with advanced AI</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <h3>Mobile Optimized</h3>
                    <p>Perfect experience on any device, anywhere</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3>Accurate Results</h3>
                    <p>Precise protein, carbs, and fat measurements</p>
                </div>
            </div>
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

<!-- Notification Container -->
<div id="notificationContainer" style="position: fixed; top: 20px; right: 20px; z-index: 1000;"></div>

<!-- Scripts -->
<script src="js/nutrition-analysis.js"></script>
<script src="js/notification.js"></script>
<script src="js/camera.js"></script>
<script src="js/file-upload.js"></script>
<script src="js/animated-value.js"></script>
<script src="js/app.js"></script>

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
