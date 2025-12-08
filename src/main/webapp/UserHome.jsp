<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Home – ExpenseFlow</title>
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
        --radius: 16px;
        --transition: 0.25s ease;
    }

    * { margin:0; padding:0; box-sizing:border-box; }

    body {
        font-family: "Inter", sans-serif;
        background: var(--bg);
        color: var(--text);
        min-height: 100vh;
    }

    /* TOP NAV */
    .header {
        background: var(--bg-secondary);
        padding: 1rem 1.5rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 1px solid rgba(148,163,184,0.15);
    }

    .logo {
        font-size: 1.2rem;
        font-weight: 600;
    }

    .user-info {
        display: flex;
        align-items: center;
        gap: 1rem;
        font-size: 0.9rem;
    }

    .user-circle {
        width: 38px;
        height: 38px;
        background: var(--accent);
        border-radius: 50%;
        display:flex;
        align-items:center;
        justify-content:center;
        font-weight:600;
    }

    /* MAIN SECTION */
    .container {
        padding: 2rem 1.5rem;
    }

    .greet {
        font-size: 1.6rem;
        font-weight: 600;
        margin-bottom: 0.2rem;
    }

    .subtext {
        color: var(--muted);
        margin-bottom: 1.5rem;
    }

    /* BALANCE CARD */
    .balance-card {
        background: linear-gradient(135deg, #4f46e5, #6366f1);
        padding: 1.6rem;
        border-radius: var(--radius);
        margin-bottom: 2rem;
        box-shadow: 0 18px 40px rgba(79,70,229,0.35);
        color: #fff;
    }

    .balance-title {
        font-size: 0.9rem;
        opacity: 0.85;
    }

    .balance-amount {
        font-size: 2.2rem;
        font-weight: 700;
        margin-top: 0.3rem;
    }

    /* QUICK ACTIONS */
    .quick-actions {
        display: flex;
        gap: 1rem;
        flex-wrap: wrap;
        margin-bottom: 2rem;
    }

    .action-btn {
        background: var(--card-bg);
        padding: 0.9rem 1rem;
        border-radius: var(--radius);
        border: 1px solid rgba(148,163,184,0.2);
        cursor: pointer;
        flex: 1;
        text-align: center;
        transition: var(--transition);
        font-size: 0.95rem;
    }

    .action-btn:hover {
        background: rgba(99,102,241,0.18);
        border-color: var(--accent);
    }

    /* GRID */
    .grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap:1.5rem;
    }

    @media (max-width: 768px) {
        .grid { grid-template-columns: 1fr; }
    }

    .card {
        background: var(--card-bg);
        padding: 1rem;
        border-radius: var(--radius);
        border: 1px solid rgba(148,163,184,0.2);
    }

    .card-title {
        font-size: 1.05rem;
        font-weight: 600;
        margin-bottom: 1rem;
    }

    /* TABLE */
    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 0.9rem;
    }

    th, td {
        padding: 0.7rem;
        border-bottom: 1px solid rgba(148,163,184,0.15);
        text-align:left;
    }

    th { color: var(--muted); }

    .pos { color: #22c55e; font-weight:600; }
    .neg { color: #ef4444; font-weight:600; }

    .category-item {
        margin-bottom: 0.8rem;
        display: flex;
        justify-content: space-between;
        font-size: 0.9rem;
    }
</style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <div class="logo">ExpenseFlow</div>

    <div class="user-info">
        Welcome, <strong>${userBean.firstName}</strong>
        <div class="user-circle">${userBean.firstName.substring(0,1)}</div>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="container">

    <div class="greet">Hello, ${userBean.firstName} 👋</div>
    <div class="subtext">Here is your financial overview today</div>

    <!-- BALANCE CARD -->
    <div class="balance-card">
        <div class="balance-title">Total Wallet Balance</div>
        <div class="balance-amount">₹42,680</div>
    </div>

    <!-- QUICK ACTIONS -->
    <div class="quick-actions">
        <button class="action-btn">➕ Add Expense</button>
        <button class="action-btn">💰 Add Income</button>
        <button class="action-btn">📂 Manage Categories</button>
    </div>

    <!-- GRID SECTIONS -->
    <div class="grid">

        <!-- RECENT TRANSACTIONS -->
        <div class="card">
            <div class="card-title">Recent Transactions</div>

            <table>
                <thead>
                <tr>
                    <th>Description</th>
                    <th>Amount</th>
                    <th>Date</th>
                </tr>
                </thead>

                <tbody>
                <tr>
                    <td>Zomato - Food</td>
                    <td class="neg">- ₹420</td>
                    <td>Today</td>
                </tr>
                <tr>
                    <td>Salary Credited</td>
                    <td class="pos">+ ₹40,000</td>
                    <td>Yesterday</td>
                </tr>
                <tr>
                    <td>Fuel</td>
                    <td class="neg">- ₹1,200</td>
                    <td>2 days ago</td>
                </tr>
                </tbody>
            </table>
        </div>

        <!-- CATEGORY SUMMARY -->
        <div class="card">
            <div class="card-title">Spending by Category</div>

            <div class="category-item">
                <span>🍽 Food</span>
                <span>- ₹2,450</span>
            </div>

            <div class="category-item">
                <span>🚗 Transport</span>
                <span>- ₹900</span>
            </div>

            <div class="category-item">
                <span>🏠 Rent</span>
                <span>- ₹10,000</span>
            </div>

            <div class="category-item">
                <span>🎉 Entertainment</span>
                <span>- ₹1,200</span>
            </div>
        </div>
    </div>
</div>

</body>
</html>
    