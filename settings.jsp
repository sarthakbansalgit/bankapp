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

// Get account info
ResultSet rs = st.executeQuery(

"select accno, balance, branch from accounts where username='"+user+"'");

String accno = "";
String balance = "";
String branch = "";

if(rs.next()) {
    accno = rs.getString("accno");
    balance = rs.getString("balance");
    branch = rs.getString("branch");
}

String message = "";
String msgType = "";
String newPass = request.getParameter("newpass");
String confirmPass = request.getParameter("confirmpass");

if(newPass != null && confirmPass != null) {
    if(!newPass.equals(confirmPass)) {
        message = "❌ Passwords do not match!";
        msgType = "error";
    } else if(newPass.length() < 4) {
        message = "❌ Password must be at least 4 characters!";
        msgType = "error";
    } else {
        try {
            st.executeUpdate(
            "update users set password='"+newPass+"' where username='"+user+"'");
            message = "Password changed successfully!";
            msgType = "success";
        } catch(Exception e) {
            message = "❌ Error changing password!";
            msgType = "error";
        }
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Settings - SecureBank</title>
    <link rel="stylesheet" href="styles.css?v=2025">
</head>
<body>
    <div class="page-wrapper">
        <header>
            <div class="header-content">
                <div class="logo">
                    <div class="logo-icon">💰</div>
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
            <div class="container transaction-container">
                <h2>⚙️ Account Settings</h2>
                
                <% if(!message.isEmpty()) { %>
                    <div class="<%= msgType %>-message">
                        <%= message %>
                    </div>
                <% } %>
                
                <!-- Account Information Section -->
                <h3 class="section-title">
                    📋 Account Information
                </h3>
                
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-label">Username</div>
                        <div class="stat-value"><%= user %></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Account Number</div>
                        <div class="stat-value"><%= accno %></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Branch</div>
                        <div class="stat-value"><%= branch %></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Current Balance</div>
                        <div class="stat-value success-text">₹<%= balance %></div>
                    </div>
                </div>
                
                <!-- Change Password Section -->
                <h3 class="section-title">
                    🔐 Change Password
                </h3>
                
                <form action="settings.jsp" method="post" class="transaction-form">
                    <div class="form-group">
                        <label for="newpass">New Password</label>
                        <input type="password" id="newpass" name="newpass" 
                               placeholder="Enter new password" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmpass">Confirm Password</label>
                        <input type="password" id="confirmpass" name="confirmpass" 
                               placeholder="Confirm new password" required>
                    </div>
                    
                    <input type="submit" value="🔄 Update Password">
                </form>
                
                <div class="back-link">
                    <a href="dashboard.jsp">← Back to Dashboard</a>
                </div>
            </div>
        </main>

        <footer>
            <div class="footer-content">
                <div class="footer-section">
                    <h4>About Us</h4>
                    <ul>
                        <li><a href="#">Our Story</a></li>
                        <li><a href="#">Careers</a></li>
                        <li><a href="#">Press</a></li>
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
                    <h4>Legal</h4>
                    <ul>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                        <li><a href="#">Security</a></li>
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
