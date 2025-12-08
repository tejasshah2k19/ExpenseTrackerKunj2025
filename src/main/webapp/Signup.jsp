<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Sign Up – ExpenseFlow</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0" />

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />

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
        max-width: 480px;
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
        width: 50px;
        height: 50px;
        background: conic-gradient(from 180deg, #22c55e, #6366f1, #06b6d4, #22c55e);
        border-radius: 50%;
        padding: 3px;
        margin: 0 auto;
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
        font-weight: 700;
        font-size: 1.2rem;
        color: var(--text);
    }

    h2 {
        text-align: center;
        margin-bottom: 1rem;
        font-size: 1.6rem;
    }

    .subtitle {
        text-align: center;
        margin-bottom: 1.8rem;
        color: var(--muted);
        font-size: 0.92rem;
    }

    label {
        font-size: 0.85rem;
        color: var(--muted);
        display: block;
        margin-bottom: 0.35rem;
    }

    input, select {
        width: 100%;
        padding: 0.75rem;
        border-radius: var(--radius);
        border: 1px solid rgba(148,163,184,0.25);
        background: #1e293b;
        color: var(--text);
        font-size: 0.9rem;
        outline: none;
        transition: border var(--transition);
        margin-bottom: 0.3rem;
    }

    input:focus, select:focus {
        border-color: var(--accent);
    }

    .text-danger {
        color: #f87171;
        font-size: 0.8rem;
        display: block;
        margin-bottom: 0.6rem;
    }

    .btn {
        width: 100%;
        padding: 0.75rem;
        border-radius: var(--radius);
        border: none;
        cursor: pointer;
        font-size: 1rem;
        font-weight: 600;
        margin-top: 0.8rem;
        background: linear-gradient(135deg, var(--accent), var(--accent-strong));
        color: white;
        transition: transform var(--transition), box-shadow var(--transition);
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

    <h2>Create Your Account</h2>
    <p class="subtitle">Join ExpenseFlow and start tracking your money smarter</p>

    <form action="SignupServlet" method="POST" novalidate="novalidate">

        <!-- FIRST NAME -->
        <label for="firstName">First Name</label>
        <input type="text" id="firstName" name="firstName" maxlength="20"
               value="${userBean.firstName}" placeholder="Enter first name" required>
        <span class="text-danger">${firstNameError}</span>

        <!-- LAST NAME -->
        <label for="lastName">Last Name</label>
        <input type="text" id="lastName" name="lastName" maxlength="20"
               value="${userBean.lastName}" placeholder="Enter last name" required>
        <span class="text-danger">${lastNameError}</span>

        <!-- GENDER -->
        <label for="gender">Gender</label>
        <select id="gender" name="gender" required>
            <option value="" disabled selected>Select Gender</option>
            <option value="Male"   ${userBean.gender == 'Male' ? 'selected' : ''}>Male</option>
            <option value="Female" ${userBean.gender == 'Female' ? 'selected' : ''}>Female</option>
            <option value="Other"  ${userBean.gender == 'Other' ? 'selected' : ''}>Other</option>
        </select>
        <span class="form-text" style="font-size:0.75rem; color:var(--muted); margin-bottom:1rem;">
            Max 6 characters allowed.
        </span>

        <!-- EMAIL -->
        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" maxlength="30"
               value="${userBean.email}" placeholder="name@example.com" required>
        <span class="text-danger">${emailError}</span>

        <!-- PASSWORD -->
        <label for="password">Password</label>
        <input type="password" id="password" name="password" maxlength="20"
               placeholder="Create a password" required>
        <span class="text-danger">${passwordError}</span>

        <!-- BIRTH YEAR -->
        <label for="bornYear">Birth Year</label>
        <input type="number" id="bornYear" name="bornYear" min="1900" max="2100"
               placeholder="YYYY" required>

        <!-- SUBMIT BTN -->
        <button class="btn" type="submit">Create Account</button>

    </form>

    <div class="extras">
        Already have an account? <a href="Login.jsp">Login</a>
    </div>
</div>

</body>
</html>
   