<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Login – ExpenseFlow</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link
    href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
    rel="stylesheet"
  />

  <style>
    :root {
      --bg: #050816;
      --card-bg: #0f172a;
      --accent: #6366f1;
      --accent-strong: #4f46e5;
      --text: #e5e7eb;
      --muted: #9ca3af;
      --radius: 16px;
      --transition: 0.25s ease;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: "Inter", sans-serif;
      background: radial-gradient(circle at top, #111827, #000);
      color: var(--text);
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      padding: 1rem;
    }

    .card {
      background: var(--card-bg);
      padding: 2rem;
      border-radius: var(--radius);
      width: 100%;
      max-width: 400px;
      border: 1px solid rgba(148,163,184,0.3);
      box-shadow: 0 25px 45px rgba(0,0,0,0.45);
      animation: fadeIn 0.7s ease;
    }

    @keyframes fadeIn {
      from {opacity: 0; transform: translateY(15px);}
      to {opacity: 1; transform: translateY(0);}
    }

    .logo {
      text-align: center;
      margin-bottom: 1.5rem;
    }

    .logo-circle {
      width: 48px;
      height: 48px;
      margin: 0 auto;
      background: conic-gradient(from 180deg, #22c55e, #6366f1, #06b6d4, #22c55e);
      border-radius: 50%;
      padding: 3px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .logo-inner {
      background: #0f172a;
      width: 100%;
      height: 100%;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--text);
      font-weight: 700;
      font-size: 1.2rem;
    }

    h2 {
      text-align: center;
      margin-bottom: 1rem;
      font-size: 1.5rem;
    }

    .subtitle {
      text-align: center;
      margin-bottom: 2rem;
      color: var(--muted);
      font-size: 0.9rem;
    }

    label {
      font-size: 0.85rem;
      color: var(--muted);
      display: block;
      margin-bottom: 0.35rem;
    }

    input {
      width: 100%;
      padding: 0.75rem;
      border-radius: var(--radius);
      border: 1px solid rgba(148,163,184,0.25);
      background: #1e293b;
      color: var(--text);
      font-size: 0.9rem;
      outline: none;
      transition: border var(--transition);
      margin-bottom: 1rem;
    }

    input:focus {
      border-color: var(--accent);
    }

    .btn {
      width: 100%;
      padding: 0.75rem;
      border-radius: var(--radius);
      border: none;
      cursor: pointer;
      font-size: 1rem;
      font-weight: 600;
      background: linear-gradient(135deg, var(--accent), var(--accent-strong));
      color: white;
      transition: transform var(--transition), box-shadow var(--transition);
      margin-top: 0.5rem;
    }

    .btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 12px 30px rgba(79, 70, 229, 0.4);
    }

    .extras {
      text-align: center;
      margin-top: 1rem;
      font-size: 0.9rem;
    }

    .extras a {
      color: var(--accent);
      text-decoration: none;
    }

    .extras a:hover {
      text-decoration: underline;
    }
  </style>
</head>

<body>
  <div class="card">
    <div class="logo">
      <div class="logo-circle">
        <div class="logo-inner">Ex</div>
      </div>
    </div>

    <h2>Welcome Back</h2>
    <p class="subtitle">Log in to continue tracking your expenses</p>

    <form action="authenticate" method="post">
      <label>Email Address</label>
      <input type="email" placeholder="example@email.com" name="email" required />

      <label>Password</label>
      <input type="password" placeholder="•••••••••" name="password" required />

      <button class="btn" type="submit">Login</button>
    </form>

    <div class="extras">
      <p>Forgot your password? <a href="#">Reset</a></p>
      <p>Don't have an account? <a href="Signup.jsp">Sign up</a></p>
    </div>
  </div>
</body>
</html>
    