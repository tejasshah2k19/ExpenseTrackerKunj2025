<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
 <!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard – ExpenseFlow</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
    :root {
        --bg: #050816;
        --bg-secondary: #0f172a;
        --card-bg: #1e293b;
        --accent: #6366f1;
        --accent-strong: #4f46e5;
        --text: #e5e7eb;
        --muted: #9ca3af;
        --radius: 14px;
        --transition: 0.25s ease;
    }

    * {
        margin:0;
        padding:0;
        box-sizing:border-box;
    }

    body {
        font-family: "Inter", sans-serif;
        background: var(--bg);
        color: var(--text);
        display: flex;
        min-height: 100vh;
    }

    a {
        text-decoration: none;
        color: inherit;
    }

    /* SIDEBAR */
    .sidebar {
        width: 240px;
        background: var(--bg-secondary);
        padding: 1.5rem 1rem;
        border-right: 1px solid rgba(148,163,184,0.15);
        position: fixed;
        top: 0;
        bottom: 0;
        left: 0;
    }

    .logo {
        display: flex;
        align-items: center;
        gap: 0.6rem;
        margin-bottom: 2rem;
        padding-left: 0.5rem;
    }

    .logo-circle {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: conic-gradient(from 140deg, #22c55e, #6366f1, #06b6d4, #22c55e);
        padding: 2px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .logo-inner {
        background: var(--bg-secondary);
        width: 100%;
        height: 100%;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight:700;
        font-size: 1rem;
    }

    .menu {
        margin-top: 1rem;
    }

    .menu-item {
        padding: 0.8rem 1rem;
        display: flex;
        align-items: center;
        gap: 0.8rem;
        font-size: 0.95rem;
        color: var(--muted);
        border-radius: var(--radius);
        margin-bottom: 0.3rem;
        transition: var(--transition);
    }

    .menu-item:hover, .menu-item.active {
        background: rgba(99,102,241,0.15);
        color: var(--text);
    }

    /* MAIN CONTENT */
    .main {
        margin-left: 240px;
        padding: 1.5rem;
        width: calc(100% - 240px);
    }

    /* TOP NAV */
    .top-nav {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 1.5rem;
        padding-bottom: 1rem;
        border-bottom: 1px solid rgba(148,163,184,0.2);
    }

    .top-title {
        font-size: 1.4rem;
        font-weight: 600;
    }

    .admin-info {
        display: flex;
        gap: 1rem;
        align-items: center;
        font-size: 0.9rem;
    }

    .admin-circle {
        width: 36px;
        height: 36px;
        border-radius: 50%;
        background: #4f46e5;
        display:flex;
        align-items:center;
        justify-content:center;
        font-size:0.9rem;
        font-weight:600;
    }

    /* CARDS */
    .cards {
        display: grid;
        grid-template-columns: repeat(auto-fit,minmax(230px,1fr));
        gap: 1rem;
    }

    .card {
        background: var(--card-bg);
        padding: 1.2rem;
        border-radius: var(--radius);
        border: 1px solid rgba(148,163,184,0.2);
    }

    .card-title {
        font-size: 0.9rem;
        color: var(--muted);
        margin-bottom: 0.4rem;
    }

    .card-value {
        font-size: 1.6rem;
        font-weight: 600;
    }

    /* TABLE + RECENT SECTION */
    .section-title {
        margin-top: 2rem;
        margin-bottom: 0.8rem;
        font-size: 1.1rem;
        font-weight: 600;
    }

    .table-box {
        background: var(--card-bg);
        padding: 1rem;
        border-radius: var(--radius);
        border:1px solid rgba(148,163,184,0.2);
        overflow-x: auto;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 0.9rem;
    }

    th, td {
        padding: 0.75rem;
        border-bottom: 1px solid rgba(148,163,184,0.15);
        text-align: left;
        color: var(--text);
    }

    th {
        color: var(--muted);
    }

    tr:hover {
        background: rgba(255,255,255,0.03);
    }

    .status-active {
        color: #22c55e;
        font-weight: 600;
    }
    .status-banned {
        color: #ef4444;
        font-weight: 600;
    }

    /* RESPONSIVE */
    @media (max-width: 768px) {
        .sidebar {
            display: none;
        }
        .main {
            margin-left: 0;
            width: 100%;
        }
    }
</style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <div class="logo">
        <div class="logo-circle"><div class="logo-inner">Ex</div></div>
        <span style="font-size:1.1rem; font-weight:600;">Admin</span>
    </div>

    <div class="menu">
        <a class="menu-item active" href="#">📊 Dashboard</a>
        <a class="menu-item" href="#">👥 Users</a>
        <a class="menu-item" href="#">💰 Expenses</a>
        <a class="menu-item" href="#">📂 Categories</a>
        <a class="menu-item" href="#">⚙ Settings</a>
        <a class="menu-item" href="logout.jsp">🚪 Logout</a>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="main">

    <!-- TOP NAV -->
    <div class="top-nav">
        <div class="top-title">Admin Dashboard</div>

        <div class="admin-info">
            <span>${user.firstName}</span>
            <div class="admin-circle">A</div>
        </div>
    </div>

    <!-- TOP CARDS -->
    <div class="cards">
        <div class="card">
            <div class="card-title">Total Users</div>
            <div class="card-value">1,245</div>
        </div>

        <div class="card">
            <div class="card-title">Total Expenses Logged</div>
            <div class="card-value">47,820</div>
        </div>

        <div class="card">
            <div class="card-title">Monthly Active Users</div>
            <div class="card-value">874</div>
        </div>

        <div class="card">
            <div class="card-title">Pending Verifications</div>
            <div class="card-value">12</div>
        </div>
    </div>

    <!-- RECENT USERS -->
    <div class="section-title">Recent Users</div>
    <div class="table-box">
        <table>
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Joined</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td>Tejas Shah</td>
                    <td>tejas@example.com</td>
                    <td>2025-01-12</td>
                    <td class="status-active">Active</td>
                </tr>

                <tr>
                    <td>Rahul Desai</td>
                    <td>rahul@example.com</td>
                    <td>2025-01-10</td>
                    <td class="status-active">Active</td>
                </tr>

                <tr>
                    <td>Aarav Patel</td>
                    <td>aarav@example.com</td>
                    <td>2025-01-09</td>
                    <td class="status-banned">Banned</td>
                </tr>

            </tbody>
        </table>
    </div>

    <!-- RECENT EXPENSES -->
    <div class="section-title">Recent Transactions</div>
    <div class="table-box">
        <table>
            <thead>
                <tr>
                    <th>User</th>
                    <th>Description</th>
                    <th>Amount</th>
                    <th>Date</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td>Tejas Shah</td>
                    <td>Groceries</td>
                    <td>₹520</td>
                    <td>Today</td>
                </tr>

                <tr>
                    <td>Rahul Desai</td>
                    <td>Fuel</td>
                    <td>₹1,200</td>
                    <td>Yesterday</td>
                </tr>

                <tr>
                    <td>Aarav Patel</td>
                    <td>Movie</td>
                    <td>₹350</td>
                    <td>2 days ago</td>
                </tr>

            </tbody>
        </table>
    </div>
</div>

</body>
</html>
 