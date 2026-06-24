<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
String user = (String)session.getAttribute("user");

if(user==null)
{
    response.sendRedirect("login.html");
    return;
}

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/Collegeproject",
"root","Diyac1709");

Statement st = con.createStatement();

// Get account number, balance and branch
ResultSet rs = st.executeQuery(
"select accno, balance, branch " +
"from accounts " +
"where username='"+user+"'");

int acc = 0;
double bal = 0;
String branch = "";

if(rs.next())
{
    acc = rs.getInt("accno");
    bal = rs.getDouble("balance");
    branch = rs.getString("branch");
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - SecureBank</title>
    <link rel="stylesheet" href="styles.css?v=2025">
</head>
<body>
    <div class="page-wrapper">
        <header>
            <div class="header-content">
                <div class="logo">
                    <div class="logo-icon">SB</div>
                    <span>SecureBank</span>
                </div>
                <div class="header-actions">
                    <div class="user-info">
                        <div class="user-avatar"><%= user.charAt(0) %></div>
                        <span><%= user %></span>
                    </div>
                    <a href="logout.jsp" class="logout-btn">Logout</a>
                </div>
            </div>
        </header>

        <main>
            <div class="container">
                <div class="dashboard-header">
                    <div class="dashboard-title">Welcome back, <%= user %></div>
                    <div class="dashboard-subtitle">Manage your account and perform transactions with ease</div>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-label">Account Number</div>
                        <div class="stat-value"><%= acc %></div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-label">Branch</div>
                        <div class="stat-value"><%= branch %></div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-label">Current Balance</div>
                        <div class="stat-value">₹ <%= String.format("%.2f", bal) %></div>
                    </div>
                </div>

                <div>
                    <h2>Quick Actions</h2>
                    <div class="action-grid">
                        <a href="deposit.jsp" class="action-btn">
                            <div class="action-btn-icon">D</div>
                            <div>Deposit</div>
                        </a>
                        <a href="withdraw.jsp" class="action-btn">
                            <div class="action-btn-icon">W</div>
                            <div>Withdraw</div>
                        </a>
                        <a href="transfer.jsp" class="action-btn">
                            <div class="action-btn-icon">T</div>
                            <div>Transfer</div>
                        </a>
                        <a href="transactions.jsp" class="action-btn">
                            <div class="action-btn-icon">H</div>
                            <div>Transactions</div>
                        </a>
                        <a href="settings.jsp" class="action-btn">
                            <div class="action-btn-icon">S</div>
                            <div>Settings</div>
                        </a>
                    </div>
                </div>
            </div>
        </main>

        <footer>
            <div class="footer-content">
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="transactions.jsp">View Transactions</a></li>
                        <li><a href="settings.jsp">Account Settings</a></li>
                        <li><a href="#">My Profile</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Support</h4>
                    <ul>
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Contact Us</a></li>
                        <li><a href="#">FAQ</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Security</h4>
                    <ul>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Security Tips</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 SecureBank. All rights reserved. | Protecting your financial security.</p>
            </div>
        </footer>
    </div>
</body>
</html>