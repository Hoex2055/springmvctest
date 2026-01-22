<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>LOGIN</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Google Fonts: Inter for a clean, professional look -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        background-color: #f0f5ff;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        overflow: hidden; 
    }

    .login-card {
        background: #ffffff; 
        border-radius: 16px;
        padding: 40px 30px;
        width: 90%;
        max-width: 380px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
        text-align: center;
        border: 1px solid #e2e8f0;
    }

    h2 {
        font-size: 1.5rem;
        font-weight: 600;
        margin-bottom: 30px;
        color: #0f172a;
        letter-spacing: -0.025em;
    }

    .form-control {
        background-color: #ffffff;
        border: 1px solid #cbd5e1;
        border-radius: 8px;
        color: #0f172a;
        padding: 12px 15px;
        margin-bottom: 20px;
        font-size: 1rem;
        transition: all 0.2s ease-in-out;
    }

    .form-control:focus {
        background-color: #ffffff;
        box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.15);
        outline: none;
        border-color: #3b82f6;
        color: #0f172a;
    }

    .btn-login {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: none;
        font-weight: 500;
        font-size: 0.95rem;
        color: #ffffff;
        background-color: #3b82f6;
        transition: all 0.2s ease;
        cursor: pointer;
    }

    .btn-login:hover {
        background-color: #2563eb;
        transform: translateY(-1px);
        box-shadow: 0 4px 12px rgba(59, 130, 246, 0.2);
    }

    .btn-login:active {
        transform: translateY(0);
    }

    ::placeholder {
        color: #94a3b8;
    }
</style>
</head>
<body>

<div class="login-card">
    <h2>LOGIN</h2>
    
    <form action="/result" method="post">
        <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
        <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
        
        <button type="submit" class="btn-login">Login</button>
    </form>
</div>

</body>
</html>
