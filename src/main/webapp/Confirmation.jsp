<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmation</title>
    <link rel="stylesheet" href="Confirmation.css">
</head>
<body>
    <div class="checkout-container">
        <div class="checkout-header">
            <div class="tick-mark">✔</div> <!-- Green Tick Mark -->
            <h1>Thank You!</h1>
            <p>Your order has been placed successfully.</p>
        </div>
        <div style="text-align: center; margin-top: 20px;">
            <a href="restaurant" class="place-order-btn">Continue Shopping</a>
        </div>
    </div>

    <!-- Confetti Effect -->
    <script>
        function createConfetti() {
            const confettiCount = 50;
            for (let i = 0; i < confettiCount; i++) {
                let confetti = document.createElement("div");
                confetti.classList.add("confetti");
                confetti.style.left = Math.random() * 100 + "vw";
                confetti.style.animationDuration = (Math.random() * 3 + 2) + "s";
                confetti.style.backgroundColor = ["gold", "red", "blue", "green", "purple", "orange"][Math.floor(Math.random() * 6)];
                document.body.appendChild(confetti);
                setTimeout(() => { confetti.remove(); }, 5000);
            }
        }
        window.onload = createConfetti;
    </script>
</body>
</html>
