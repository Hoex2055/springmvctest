<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Congratulations</title>

    <!-- Google Fonts: Inter and Great Vibes for the cursive style -->
    <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --bg-color: #f0f5ff;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --accent-blue: #3b82f6;
            --border-color: #e2e8f0;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }

        .congratulations-card {
            background: var(--card-bg);
            border-radius: 24px;
            padding: 60px 40px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.05);
            text-align: center;
            border: 1px solid var(--border-color);
            position: relative;
            overflow: hidden;
        }

        /* Decorative background element */
        .congratulations-card::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(59, 130, 246, 0.04) 0%, transparent 60%);
            pointer-events: none;
        }

        h1 {
            font-family: 'Great Vibes', cursive;
            font-size: 4rem;
            font-weight: 400;
            color: var(--accent-blue);
            margin: 0 0 20px 0;
            line-height: 1.2;
        }

        .email-display {
            font-size: 1.25rem;
            color: var(--text-main);
            font-weight: 500;
            letter-spacing: -0.01em;
            word-break: break-all;
            opacity: 0.8;
        }

        /* Animation */
        .fade-up {
            animation: fadeUp 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }

        @keyframes fadeUp {
            from { 
                opacity: 0; 
                transform: translateY(30px); 
            }
            to { 
                opacity: 1; 
                transform: translateY(0); 
            }
        }

        @media (max-width: 480px) {
            h1 {
                font-size: 3rem;
            }
            .email-display {
                font-size: 1.1rem;
            }
        }
    </style>
</head>
<body>

<div class="congratulations-card fade-up">
    <h1>Congratulations</h1>
    <div class="email-display" id="email-text">
        ${email}
    </div>
</div>

<script>
    /**
     * Preview helper: If an email is provided in the URL query string, 
     * it will display here for testing purposes.
     */
    const urlParams = new URLSearchParams(window.location.search);
    const emailParam = urlParams.get('email');
    if (emailParam) {
        document.getElementById('email-text').textContent = emailParam;
    }
</script>

</body>
</html>