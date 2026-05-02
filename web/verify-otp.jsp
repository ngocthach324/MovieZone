<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xác thực OTP - MovieZone</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <style>
        .otp-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: radial-gradient(circle at center, #1a1a1a 0%, #000 100%);
            padding: 20px;
        }
        .otp-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 40px;
            width: 100%;
            max-width: 450px;
            text-align: center;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }
        .otp-icon {
            width: 80px;
            height: 80px;
            background: rgba(245, 197, 24, 0.1);
            color: #f5c518;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 24px;
        }
        .otp-card h2 {
            font-size: 2rem;
            margin-bottom: 12px;
            color: #fff;
        }
        .otp-card p {
            color: rgba(255, 255, 255, 0.6);
            margin-bottom: 32px;
            line-height: 1.6;
        }
        .otp-input-group {
            display: flex;
            gap: 12px;
            justify-content: center;
            margin-bottom: 32px;
        }
        .otp-field {
            width: 50px;
            height: 60px;
            background: rgba(255, 255, 255, 0.08);
            border: 2px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            color: #fff;
            font-size: 1.5rem;
            font-weight: bold;
            text-align: center;
            transition: all 0.3s ease;
        }
        .otp-field:focus {
            border-color: #f5c518;
            background: rgba(255, 255, 255, 0.12);
            outline: none;
            box-shadow: 0 0 15px rgba(245, 197, 24, 0.3);
        }
        .btn-verify {
            width: 100%;
            padding: 16px;
            background: #f5c518;
            color: #000;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }
        .btn-verify:hover {
            background: #e2b616;
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(245, 197, 24, 0.2);
        }
        .resend-text {
            color: rgba(255, 255, 255, 0.4);
            font-size: 0.9rem;
        }
        .resend-link {
            color: #f5c518;
            text-decoration: none;
            font-weight: 600;
        }
        .resend-link:hover {
            text-decoration: underline;
        }
        .error-msg {
            background: rgba(255, 71, 87, 0.1);
            color: #ff4757;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 24px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <div class="otp-container">
        <div class="otp-card">
            <div class="otp-icon">
                <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="M9 12l2 2 4-4"/>
                </svg>
            </div>
            <h2>Xác thực OTP</h2>
            <p>Chúng tôi đã gửi mã xác thực gồm 6 chữ số đến email của bạn. Vui lòng nhập mã để tiếp tục.</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error-msg"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="verifyOTP" method="POST">
                <div class="otp-input-group">
                    <input type="text" name="otp1" class="otp-field" maxlength="1" oninput="moveNext(this, 'otp2')" required>
                    <input type="text" name="otp2" class="otp-field" maxlength="1" oninput="moveNext(this, 'otp3')" id="otp2" required>
                    <input type="text" name="otp3" class="otp-field" maxlength="1" oninput="moveNext(this, 'otp4')" id="otp3" required>
                    <input type="text" name="otp4" class="otp-field" maxlength="1" oninput="moveNext(this, 'otp5')" id="otp4" required>
                    <input type="text" name="otp5" class="otp-field" maxlength="1" oninput="moveNext(this, 'otp6')" id="otp5" required>
                    <input type="text" name="otp6" class="otp-field" maxlength="1" id="otp6" required>
                </div>
                <button type="submit" class="btn-verify">Xác nhận đăng nhập</button>
            </form>

            <div class="resend-text">
                Không nhận được mã? <a href="#" class="resend-link">Gửi lại mã</a>
            </div>
        </div>
    </div>

    <script>
        function moveNext(current, nextId) {
            if (current.value.length === 1) {
                document.getElementById(nextId).focus();
            }
        }
        
        // Tự động focus ô đầu tiên
        window.onload = () => {
            document.getElementsByName('otp1')[0].focus();
        }
    </script>
</body>
</html>
