<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>ExpenseFlow – Smart Expense Tracker</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta
    name="description"
    content="ExpenseFlow helps you track spending, set budgets, and reach your financial goals with ease."
  />
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link
    href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
    rel="stylesheet"
  />
  <style>
    :root {
      --bg: #050816;
      --bg-alt: #070b1f;
      --card-bg: #0f172a;
      --accent: #6366f1;
      --accent-soft: rgba(99, 102, 241, 0.1);
      --accent-strong: #4f46e5;
      --text: #e5e7eb;
      --muted: #9ca3af;
      --border: #1f2937;
      --danger: #f97373;
      --success: #22c55e;
      --warning: #facc15;
      --radius-lg: 18px;
      --radius-xl: 22px;
      --shadow-soft: 0 22px 45px rgba(15, 23, 42, 0.65);
      --transition: 0.2s ease-out;
      --max-width: 1120px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: "Inter", system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
      background: radial-gradient(circle at top, #111827 0, #020617 48%, #000 100%);
      color: var(--text);
      -webkit-font-smoothing: antialiased;
    }

    img {
      max-width: 100%;
      display: block;
    }

    a {
      color: inherit;
      text-decoration: none;
    }

    button {
      font-family: inherit;
    }

    .page {
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    .container {
      width: 100%;
      max-width: var(--max-width);
      margin: 0 auto;
      padding: 0 1.25rem;
    }

    /* NAVBAR */
    .nav {
      position: sticky;
      top: 0;
      z-index: 20;
      backdrop-filter: blur(20px);
      background: linear-gradient(to bottom, rgba(2, 6, 23, 0.9), rgba(2, 6, 23, 0.6));
      border-bottom: 1px solid rgba(148, 163, 184, 0.12);
    }

    .nav-inner {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0.85rem 0;
    }

    .logo-wrap {
      display: flex;
      align-items: center;
      gap: 0.6rem;
    }

    .logo-icon {
      width: 32px;
      height: 32px;
      border-radius: 999px;
      background: conic-gradient(from 140deg, #22c55e, #6366f1, #06b6d4, #22c55e);
      padding: 2px;
      position: relative;
    }

    .logo-icon-inner {
      width: 100%;
      height: 100%;
      border-radius: inherit;
      background: radial-gradient(circle at 0 0, #1e293b, #020617);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 0.9rem;
      font-weight: 700;
      color: #e5e7eb;
    }

    .logo-text-main {
      font-weight: 600;
      font-size: 1.05rem;
      letter-spacing: 0.02em;
    }

    .logo-text-sub {
      font-size: 0.75rem;
      color: var(--muted);
    }

    .nav-links {
      display: none;
      align-items: center;
      gap: 1.5rem;
      font-size: 0.9rem;
    }

    .nav-link {
      color: var(--muted);
      transition: color var(--transition), transform var(--transition);
    }

    .nav-link:hover {
      color: var(--text);
      transform: translateY(-1px);
    }

    .nav-cta {
      display: none;
      align-items: center;
      gap: 0.75rem;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border-radius: 999px;
      border: 1px solid transparent;
      padding: 0.6rem 1.3rem;
      font-size: 0.9rem;
      font-weight: 500;
      cursor: pointer;
      transition: background var(--transition), transform var(--transition), box-shadow var(--transition), border-color var(--transition), color var(--transition);
      white-space: nowrap;
    }

    .btn-ghost {
      background: transparent;
      color: var(--muted);
      border-color: rgba(148, 163, 184, 0.35);
    }

    .btn-ghost:hover {
      color: var(--text);
      border-color: var(--accent);
      transform: translateY(-1px);
      box-shadow: 0 12px 25px rgba(15, 23, 42, 0.7);
    }

    .btn-primary {
      background: linear-gradient(135deg, var(--accent), var(--accent-strong));
      color: #f9fafb;
      box-shadow: 0 18px 35px rgba(79, 70, 229, 0.55);
    }

    .btn-primary:hover {
      transform: translateY(-1px) translateX(-1px);
      box-shadow: 0 18px 40px rgba(79, 70, 229, 0.7);
    }

    .btn-sm {
      padding: 0.45rem 1rem;
      font-size: 0.8rem;
    }

    .nav-toggle {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 34px;
      height: 34px;
      border-radius: 999px;
      border: 1px solid rgba(148, 163, 184, 0.6);
      background: radial-gradient(circle at 0 0, #111827, #020617);
      cursor: pointer;
    }

    .nav-toggle span {
      width: 16px;
      height: 2px;
      background: #e5e7eb;
      position: relative;
      border-radius: 999px;
      transition: transform 0.2s ease, opacity 0.2s ease;
    }

    .nav-toggle span::before,
    .nav-toggle span::after {
      content: "";
      position: absolute;
      width: 16px;
      height: 2px;
      background: inherit;
      border-radius: inherit;
      left: 0;
      transition: inherit;
    }

    .nav-toggle span::before {
      top: -5px;
    }

    .nav-toggle span::after {
      top: 5px;
    }

    .nav-toggle.open span {
      transform: rotate(45deg);
    }

    .nav-toggle.open span::before {
      transform: rotate(-90deg) translateX(-5px);
      top: 0;
    }

    .nav-toggle.open span::after {
      opacity: 0;
    }

    .nav-mobile {
      display: none;
      flex-direction: column;
      gap: 0.85rem;
      padding: 0.75rem 0 1rem;
      font-size: 0.9rem;
    }

    .nav-mobile a {
      color: var(--muted);
    }

    .nav-mobile a:hover {
      color: var(--text);
    }

    /* HERO */
    .hero {
      padding: 2.6rem 0 3.5rem;
    }

    .hero-grid {
      display: grid;
      grid-template-columns: minmax(0, 1.2fr);
      gap: 2.25rem;
      align-items: center;
    }

    .badge {
      display: inline-flex;
      align-items: center;
      gap: 0.4rem;
      border-radius: 999px;
      padding: 0.2rem 0.55rem 0.2rem 0.2rem;
      background: rgba(22, 163, 74, 0.08);
      border: 1px solid rgba(34, 197, 94, 0.25);
      font-size: 0.75rem;
      color: #bbf7d0;
      margin-bottom: 0.85rem;
    }

    .badge-dot {
      width: 18px;
      height: 18px;
      border-radius: 999px;
      background: radial-gradient(circle at 30% 30%, #4ade80, #22c55e, #166534);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      box-shadow: 0 0 20px rgba(34, 197, 94, 0.8);
    }

    .badge-dot-inner {
      width: 5px;
      height: 5px;
      border-radius: 999px;
      background: #f9fafb;
    }

    .hero-title {
      font-size: clamp(2.1rem, 4vw, 3.1rem);
      line-height: 1.1;
      letter-spacing: 0.01em;
      margin-bottom: 0.85rem;
    }

    .hero-title span {
      background: linear-gradient(120deg, #a855f7, #6366f1, #22c55e);
      -webkit-background-clip: text;
      color: transparent;
    }

    .hero-subtitle {
      font-size: 0.98rem;
      color: var(--muted);
      max-width: 32rem;
      line-height: 1.6;
      margin-bottom: 1.3rem;
    }

    .hero-cta-row {
      display: flex;
      flex-wrap: wrap;
      gap: 0.8rem;
      align-items: center;
      margin-bottom: 1.4rem;
    }

    .hero-secondary {
      font-size: 0.8rem;
      color: var(--muted);
      display: flex;
      align-items: center;
      gap: 0.35rem;
    }

    .hero-secondary-dot {
      width: 6px;
      height: 6px;
      border-radius: 999px;
      background: #22c55e;
      box-shadow: 0 0 12px rgba(34, 197, 94, 0.8);
    }

    .hero-stats-row {
      display: flex;
      flex-wrap: wrap;
      gap: 1.6rem;
      font-size: 0.78rem;
      color: var(--muted);
    }

    .hero-stat {
      display: flex;
      flex-direction: column;
      gap: 0.15rem;
    }

    .hero-stat strong {
      font-size: 1rem;
      color: #e5e7eb;
    }

    .hero-right {
      position: relative;
    }

    .glass-card {
      position: relative;
      border-radius: var(--radius-xl);
      padding: 1.2rem 1.1rem;
      background: radial-gradient(circle at top left, rgba(79, 70, 229, 0.24), rgba(15, 23, 42, 0.98));
      border: 1px solid rgba(148, 163, 184, 0.35);
      box-shadow: var(--shadow-soft);
      overflow: hidden;
    }

    .glass-card::before {
      content: "";
      position: absolute;
      inset: -40%;
      opacity: 0.11;
      background-image: radial-gradient(circle at 0 0, rgba(148, 163, 184, 0.3) 0, transparent 50%),
        radial-gradient(circle at 100% 0, rgba(129, 140, 248, 0.4) 0, transparent 50%);
      pointer-events: none;
    }

    .card-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1rem;
      position: relative;
      z-index: 1;
    }

    .card-title {
      font-size: 0.9rem;
      font-weight: 600;
      display: flex;
      align-items: center;
      gap: 0.4rem;
    }

    .card-pill {
      padding: 0.15rem 0.55rem;
      border-radius: 999px;
      font-size: 0.7rem;
      background: rgba(15, 23, 42, 0.8);
      border: 1px solid rgba(148, 163, 184, 0.32);
      color: var(--muted);
    }

    .card-tabs {
      display: inline-flex;
      border-radius: 999px;
      background: rgba(15, 23, 42, 0.9);
      border: 1px solid rgba(148, 163, 184, 0.32);
      padding: 0.15rem;
      gap: 0.2rem;
    }

    .tab-pill {
      border-radius: 999px;
      padding: 0.25rem 0.7rem;
      font-size: 0.7rem;
      cursor: pointer;
      white-space: nowrap;
    }

    .tab-pill.active {
      background: linear-gradient(120deg, #6366f1, #22c55e);
      color: #f9fafb;
    }

    .summary-row {
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 0.5rem;
      margin-bottom: 1rem;
      position: relative;
      z-index: 1;
    }

    .summary-item {
      border-radius: var(--radius-lg);
      background: rgba(15, 23, 42, 0.85);
      border: 1px solid rgba(148, 163, 184, 0.2);
      padding: 0.6rem;
      font-size: 0.7rem;
    }

    .summary-label {
      color: var(--muted);
      margin-bottom: 0.25rem;
    }

    .summary-value {
      font-weight: 600;
      display: flex;
      align-items: center;
      gap: 0.25rem;
    }

    .summary-value span {
      font-size: 0.7rem;
      font-weight: 500;
    }

    .chip-success {
      color: var(--success);
    }

    .chip-danger {
      color: var(--danger);
    }

    .chip-warning {
      color: var(--warning);
    }

    .transactions {
      border-radius: var(--radius-lg);
      background: rgba(15, 23, 42, 0.9);
      border: 1px solid rgba(148, 163, 184, 0.25);
      padding: 0.65rem 0.6rem 0.5rem;
      font-size: 0.75rem;
      position: relative;
      z-index: 1;
    }

    .transactions-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 0.5rem;
    }

    .transactions-header span {
      font-size: 0.7rem;
      color: var(--muted);
    }

    .transactions-badge {
      padding: 0.1rem 0.5rem;
      border-radius: 999px;
      background: rgba(79, 70, 229, 0.13);
      border: 1px solid rgba(129, 140, 248, 0.4);
      color: #a5b4fc;
      font-size: 0.65rem;
    }

    .transaction-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0.38rem 0.1rem;
    }

    .transaction-main {
      display: flex;
      align-items: center;
      gap: 0.55rem;
    }

    .transaction-icon {
      width: 26px;
      height: 26px;
      border-radius: 999px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 0.8rem;
      background: rgba(15, 23, 42, 0.9);
      border: 1px solid rgba(148, 163, 184, 0.4);
    }

    .transaction-meta {
      display: flex;
      flex-direction: column;
      gap: 0.05rem;
    }

    .transaction-title {
      font-size: 0.75rem;
    }

    .transaction-time {
      font-size: 0.65rem;
      color: var(--muted);
    }

    .transaction-amount {
      font-size: 0.75rem;
      font-weight: 600;
    }

    .transaction-amount.negative {
      color: var(--danger);
    }

    .transaction-amount.positive {
      color: var(--success);
    }

    .transaction-tag {
      font-size: 0.65rem;
      color: var(--muted);
      border-radius: 999px;
      border: 1px solid rgba(148, 163, 184, 0.4);
      padding: 0.1rem 0.45rem;
      margin-left: 0.4rem;
    }

    .floating-pill {
      position: absolute;
      right: -10px;
      top: -14px;
      padding: 0.35rem 0.6rem;
      border-radius: 999px;
      background: rgba(15, 23, 42, 0.95);
      border: 1px solid rgba(148, 163, 184, 0.45);
      font-size: 0.65rem;
      display: flex;
      align-items: center;
      gap: 0.4rem;
      color: var(--muted);
    }

    .floating-pill-dot {
      width: 7px;
      height: 7px;
      border-radius: 999px;
      background: #22c55e;
      box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);
    }

    .glow-orbit {
      position: absolute;
      inset: -40px;
      border-radius: 999px;
      border: 1px solid rgba(55, 65, 81, 0.35);
      pointer-events: none;
      opacity: 0.65;
    }

    .glow-orbit::before {
      content: "";
      position: absolute;
      inset: -120%;
      background: radial-gradient(circle at 0 0, rgba(94, 234, 212, 0.45), transparent 50%);
      opacity: 0.5;
    }

    /* FEATURES */
    .section {
      padding: 0 0 3.2rem;
    }

    .section-header {
      text-align: center;
      margin-bottom: 2rem;
    }

    .eyebrow {
      font-size: 0.8rem;
      text-transform: uppercase;
      letter-spacing: 0.18em;
      color: var(--muted);
      margin-bottom: 0.3rem;
    }

    .section-title {
      font-size: 1.6rem;
      margin-bottom: 0.4rem;
    }

    .section-subtitle {
      font-size: 0.92rem;
      color: var(--muted);
      max-width: 28rem;
      margin: 0 auto;
      line-height: 1.6;
    }

    .features-grid {
      display: grid;
      grid-template-columns: minmax(0, 1fr);
      gap: 1rem;
    }

    .feature-card {
      border-radius: var(--radius-lg);
      background: rgba(15, 23, 42, 0.9);
      border: 1px solid rgba(148, 163, 184, 0.28);
      padding: 1rem;
      box-shadow: 0 18px 32px rgba(15, 23, 42, 0.75);
      display: flex;
      flex-direction: column;
      gap: 0.55rem;
      transition: transform var(--transition), box-shadow var(--transition), border-color var(--transition), background var(--transition);
    }

    .feature-card:hover {
      transform: translateY(-3px);
      box-shadow: 0 24px 40px rgba(15, 23, 42, 0.85);
      border-color: rgba(129, 140, 248, 0.65);
      background: radial-gradient(circle at top left, rgba(79, 70, 229, 0.25), rgba(15, 23, 42, 0.95));
    }

    .feature-icon {
      width: 32px;
      height: 32px;
      border-radius: 999px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.05rem;
      background: rgba(79, 70, 229, 0.16);
      border: 1px solid rgba(129, 140, 248, 0.65);
      margin-bottom: 0.3rem;
    }

    .feature-title {
      font-size: 0.95rem;
      font-weight: 600;
    }

    .feature-text {
      font-size: 0.85rem;
      color: var(--muted);
      line-height: 1.6;
    }

    .feature-meta {
      font-size: 0.78rem;
      color: #a5b4fc;
      margin-top: 0.25rem;
    }

    /* CTA STRIP */
    .cta-strip {
      margin-top: 0.5rem;
      padding: 1.1rem 1rem;
      border-radius: var(--radius-xl);
      background: linear-gradient(135deg, rgba(79, 70, 229, 0.95), rgba(147, 51, 234, 0.95));
      display: flex;
      flex-direction: column;
      gap: 0.6rem;
      align-items: flex-start;
      box-shadow: 0 22px 40px rgba(79, 70, 229, 0.8);
    }

    .cta-strip h3 {
      font-size: 1.05rem;
    }

    .cta-strip p {
      font-size: 0.83rem;
      color: rgba(243, 244, 246, 0.88);
      max-width: 26rem;
    }

    .cta-strip-bottom {
      display: flex;
      flex-wrap: wrap;
      gap: 0.7rem;
      align-items: center;
    }

    .cta-strip-note {
      font-size: 0.78rem;
      color: rgba(226, 232, 240, 0.85);
    }

    .bullet-row {
      display: flex;
      gap: 1rem;
      font-size: 0.78rem;
      color: var(--muted);
      margin-top: 0.5rem;
      flex-wrap: wrap;
    }

    .bullet-row span {
      display: inline-flex;
      align-items: center;
      gap: 0.25rem;
    }

    .bullet-dot {
      width: 4px;
      height: 4px;
      border-radius: 999px;
      background: rgba(148, 163, 184, 0.8);
    }

    /* FOOTER */
    .footer {
      border-top: 1px solid rgba(31, 41, 55, 0.9);
      padding: 1.4rem 0 1.6rem;
      margin-top: auto;
      color: var(--muted);
      font-size: 0.78rem;
    }

    .footer-inner {
      display: flex;
      flex-direction: column;
      gap: 0.75rem;
    }

    .footer-links {
      display: flex;
      gap: 0.85rem;
      flex-wrap: wrap;
    }

    .footer-links a {
      color: var(--muted);
    }

    .footer-links a:hover {
      color: var(--text);
    }

    .footer-right {
      display: flex;
      gap: 1.2rem;
      flex-wrap: wrap;
    }

    @media (min-width: 640px) {
      .hero {
        padding: 3.2rem 0 4.2rem;
      }

      .hero-grid {
        grid-template-columns: minmax(0, 1.1fr) minmax(0, 1fr);
      }

      .cta-strip {
        flex-direction: row;
        justify-content: space-between;
        align-items: center;
      }

      .cta-strip p {
        margin-bottom: 0;
      }
    }

    @media (min-width: 768px) {
      .nav-links {
        display: flex;
      }

      .nav-cta {
        display: flex;
      }

      .nav-toggle {
        display: none;
      }

      .nav-mobile {
        display: none !important;
      }

      .hero-title {
        font-size: clamp(2.4rem, 4vw, 3.3rem);
      }

      .features-grid {
        grid-template-columns: repeat(3, minmax(0, 1fr));
      }

      .footer-inner {
        flex-direction: row;
        justify-content: space-between;
        align-items: center;
      }
    }
  </style>
</head>
<body>
  <div class="page">
    <!-- NAVBAR -->
    <header class="nav">
      <div class="container nav-inner">
        <div class="logo-wrap">
          <div class="logo-icon">
            <div class="logo-icon-inner">Ex</div>
          </div>
          <div>
            <div class="logo-text-main">ExpenseFlow</div>
            <div class="logo-text-sub">Track • Save • Grow</div>
          </div>
        </div>

        <nav class="nav-links">
          <a href="#features" class="nav-link">Features</a>
          <a href="#how-it-works" class="nav-link">How it works</a>
          <a href="#pricing" class="nav-link">Pricing</a>
        </nav>

        <div class="nav-cta">
          <a class="btn btn-ghost btn-sm" href="Login.jsp">Log in</a>
          <a class="btn btn-primary btn-sm" href="Signup.jsp">Get Started</a>
        </div>

        <button class="nav-toggle" id="navToggle" aria-label="Toggle navigation">
          <span></span>
        </button>
      </div>

      <!-- Mobile menu -->
      <div class="container nav-mobile" id="navMobile">
        <a href="#features">Features</a>
        <a href="#how-it-works">How it works</a>
        <a href="#pricing">Pricing</a>
        <div style="display:flex; gap:0.5rem; margin-top:0.5rem;">
          <button class="btn btn-ghost btn-sm" style="flex:1;">Log in</button>
          <button class="btn btn-primary btn-sm" style="flex:1;">Get Started</button>
        </div>
      </div>
    </header>

    <!-- HERO -->
    <main>
      <section class="hero">
        <div class="container hero-grid">
          <div>
            <div class="badge">
              <div class="badge-dot"><div class="badge-dot-inner"></div></div>
              Live overview of your money in 30 seconds
            </div>

            <h1 class="hero-title">
              Take control of your money
              <span>without spreadsheets.</span>
            </h1>

            <p class="hero-subtitle">
              ExpenseFlow is a simple, visual expense tracker that helps you manage budgets, track every rupee, and build better money habits—across web & mobile.
            </p>

            <div class="hero-cta-row">
              <button class="btn btn-primary">
                Start free – no card needed
              </button>
              <button class="btn btn-ghost">
                View demo
              </button>
            </div>

            <div class="hero-secondary">
              <span class="hero-secondary-dot"></span>
              14-day free trial · Syncs across devices · Cancel anytime
            </div>

            <div class="hero-stats-row" style="margin-top:1.1rem;">
              <div class="hero-stat">
                <strong>₹1.2 Cr+</strong>
                <span>tracked by users this year</span>
              </div>
              <div class="hero-stat">
                <strong>4.9 ★</strong>
                <span>average rating from 2,100+ users</span>
              </div>
              <div class="hero-stat">
                <strong>3 mins</strong>
                <span>to set up your first budget</span>
              </div>
            </div>
          </div>

          <!-- Mock UI card -->
          <div class="hero-right">
            <div class="glass-card">
              <div class="card-header">
                <div>
                  <div class="card-title">
                    Monthly Overview
                    <span class="card-pill">August 2025</span>
                  </div>
                </div>
                <div class="card-tabs">
                  <div class="tab-pill active">Summary</div>
                  <div class="tab-pill">Categories</div>
                </div>
              </div>

              <div class="summary-row">
                <div class="summary-item">
                  <div class="summary-label">Income</div>
                  <div class="summary-value chip-success">
                    ₹75,000
                    <span>(+12%)</span>
                  </div>
                </div>
                <div class="summary-item">
                  <div class="summary-label">Spent</div>
                  <div class="summary-value chip-danger">
                    ₹42,350
                    <span>(-5%)</span>
                  </div>
                </div>
                <div class="summary-item">
                  <div class="summary-label">Saved</div>
                  <div class="summary-value chip-warning">
                    ₹32,650
                    <span>43% of income</span>
                  </div>
                </div>
              </div>

              <div class="transactions">
                <div class="transactions-header">
                  <span>Today’s activity</span>
                  <span class="transactions-badge">Smart categorisation ✓</span>
                </div>

                <div class="transaction-row">
                  <div class="transaction-main">
                    <div class="transaction-icon">🍽</div>
                    <div class="transaction-meta">
                      <div class="transaction-title">Swiggy order</div>
                      <div class="transaction-time">Food · 9:42 PM</div>
                    </div>
                  </div>
                  <div class="transaction-amount negative">
                    - ₹420
                    <span class="transaction-tag">Auto-tracked</span>
                  </div>
                </div>

                <div class="transaction-row">
                  <div class="transaction-main">
                    <div class="transaction-icon">🚗</div>
                    <div class="transaction-meta">
                      <div class="transaction-title">Uber to office</div>
                      <div class="transaction-time">Transport · 8:15 AM</div>
                    </div>
                  </div>
                  <div class="transaction-amount negative">
                    - ₹210
                  </div>
                </div>

                <div class="transaction-row">
                  <div class="transaction-main">
                    <div class="transaction-icon">💰</div>
                    <div class="transaction-meta">
                      <div class="transaction-title">Salary credited</div>
                      <div class="transaction-time">Income · Yesterday</div>
                    </div>
                  </div>
                  <div class="transaction-amount positive">
                    + ₹60,000
                  </div>
                </div>
              </div>

              <div class="floating-pill">
                <span class="floating-pill-dot"></span>
                You’re on track to save 38% this month
              </div>

              <div class="glow-orbit"></div>
            </div>
          </div>
        </div>
      </section>

      <!-- FEATURES -->
      <section id="features" class="section">
        <div class="container">
          <div class="section-header">
            <div class="eyebrow">DESIGNED FOR REAL LIFE</div>
            <h2 class="section-title">Everything you need to stay on top of expenses.</h2>
            <p class="section-subtitle">
              Forget manual Excel sheets. ExpenseFlow gives you clean visuals, smart automation, and simple controls to manage money your way.
            </p>
          </div>

          <div class="features-grid">
            <div class="feature-card">
              <div class="feature-icon">📊</div>
              <h3 class="feature-title">Real-time dashboards</h3>
              <p class="feature-text">
                See where your money goes—today, this week, or this month—using clean charts and category breakdowns.
              </p>
              <div class="feature-meta">Daily / weekly / monthly views</div>
            </div>

            <div class="feature-card">
              <div class="feature-icon">🎯</div>
              <h3 class="feature-title">Smart budgets & alerts</h3>
              <p class="feature-text">
                Set spending limits for categories like food, travel, and shopping. Get gentle alerts before you overshoot.
              </p>
              <div class="feature-meta">Custom rules & reminders</div>
            </div>

            <div class="feature-card">
              <div class="feature-icon">🔄</div>
              <h3 class="feature-title">Sync across devices</h3>
              <p class="feature-text">
                Access your data securely from web, tablet, or mobile. Your changes update everywhere instantly.
              </p>
              <div class="feature-meta">Cloud backup included</div>
            </div>
          </div>

          <div id="how-it-works" style="margin-top:2.2rem;">
            <div class="section-header" style="margin-bottom:1.4rem;">
              <div class="eyebrow">HOW IT WORKS</div>
              <h2 class="section-title" style="font-size:1.4rem;">3 simple steps to clarity.</h2>
            </div>

            <div class="features-grid" style="gap:0.9rem;">
              <div class="feature-card">
                <div class="feature-icon">1️⃣</div>
                <h3 class="feature-title">Create your first wallet</h3>
                <p class="feature-text">
                  Add your main accounts—salary, UPI wallet, or cash. Set your starting balance in seconds.
                </p>
              </div>
              <div class="feature-card">
                <div class="feature-icon">2️⃣</div>
                <h3 class="feature-title">Log expenses in seconds</h3>
                <p class="feature-text">
                  Add transactions with one tap, or let smart rules auto-categorise recurring expenses for you.
                </p>
              </div>
              <div class="feature-card">
                <div class="feature-icon">3️⃣</div>
                <h3 class="feature-title">Review & adjust weekly</h3>
                <p class="feature-text">
                  Quickly review weekly insights, adjust budgets, and see how your savings trend improves over time.
                </p>
              </div>
            </div>
          </div>

          <!-- CTA strip -->
          <div class="cta-strip" id="pricing">
            <div>
              <h3>Start tracking for free. Upgrade only if you love it.</h3>
              <p>
                Free plan includes unlimited manual transactions, 3 budgets, and 1 wallet. Pro unlocks multiple wallets, export, and advanced analytics.
              </p>
            </div>
            <div class="cta-strip-bottom">
              <button class="btn btn-primary btn-sm" style="background: #f9fafb; color:#020617; box-shadow:none;">
                Try Pro for 14 days
              </button>
              <div class="cta-strip-note">
                From just ₹99/month · No hidden fees
              </div>
            </div>
          </div>

          <div class="bullet-row">
            <span><span class="bullet-dot"></span>No ads</span>
            <span><span class="bullet-dot"></span>Your data encrypted & backed up</span>
            <span><span class="bullet-dot"></span>Export to Excel / CSV anytime</span>
          </div>
        </div>
      </section>
    </main>

    <!-- FOOTER -->
    <footer class="footer">
      <div class="container footer-inner">
        <div>© <span id="yearSpan"></span> ExpenseFlow. All rights reserved.</div>
        <div class="footer-right">
          <div class="footer-links">
            <a href="#">Privacy</a>
            <a href="#">Terms</a>
            <a href="#">Support</a>
          </div>
          <div>Made for modern money management.</div>
        </div>
      </div>
    </footer>
  </div>

  <script>
    // Mobile nav toggle
    const navToggle = document.getElementById("navToggle");
    const navMobile = document.getElementById("navMobile");

    navToggle.addEventListener("click", () => {
      navToggle.classList.toggle("open");
      const isOpen = navMobile.style.display === "flex";
      navMobile.style.display = isOpen ? "none" : "flex";
    });

    // Current year in footer
    document.getElementById("yearSpan").textContent = new Date().getFullYear();
  </script>
</body>
</html>

