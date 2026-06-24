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

// Get sender account info
ResultSet rs = st.executeQuery(
"select accno, balance from accounts where username='"+user+"'");

int senderAcc = 0;
double balance = 0;

if(rs.next()) {
    senderAcc = rs.getInt("accno");
    balance = rs.getDouble("balance");
}

String recipient = request.getParameter("recipient");
String amount = request.getParameter("amount");
String message = "";
String msgType = "";

if(recipient != null && amount != null) {
    try {
        double transferAmount = Double.parseDouble(amount);
        
        if(transferAmount <= 0) {
            message = "❌ Transfer amount must be greater than 0!";
            msgType = "error";
        } else if(transferAmount > balance) {
            message = "❌ Insufficient balance for this transfer!";
            msgType = "error";
        } else {
            // Check if recipient exists
            ResultSet checkRecipient = st.executeQuery(
            "select accno from accounts where username='"+recipient+"'");
            
            if(!checkRecipient.next()) {
                message = "❌ Recipient account not found!";
                msgType = "error";
            } else {
                int recipientAcc = checkRecipient.getInt("accno");
                
                // Deduct from sender
                st.executeUpdate(
                "update accounts set balance = balance - "+transferAmount+
                " where accno="+senderAcc);
                
                // Add to recipient
                st.executeUpdate(
                "update accounts set balance = balance + "+transferAmount+
                " where accno="+recipientAcc);
                
                // Log transaction for sender
                st.executeUpdate(
                "insert into transactions (accno, type, amount, timestamp) " +
                "values ("+senderAcc+",'transfer_out',"+transferAmount+", NOW())");
                
                // Log transaction for recipient
                st.executeUpdate(
                "insert into transactions (accno, type, amount, timestamp) " +
                "values ("+recipientAcc+",'transfer_in',"+transferAmount+", NOW())");
                
                message = "Transfer of ₹" + String.format("%.2f", transferAmount) + " to " + recipient + " successful!";
                msgType = "success";
                
                // Update balance
                balance -= transferAmount;
            }
        }
    } catch(NumberFormatException e) {
        message = "❌ Please enter a valid amount!";
        msgType = "error";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transfer Money - SecureBank</title>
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
                <h2>💸 Transfer Money</h2>
                
                <% if(!message.isEmpty()) { %>
                    <div class="<%= msgType %>-message">
                        <%= message %>
                    </div>
                <% } %>
                
                <div class="stat-card">
                    <div class="stat-label">Current Balance</div>
                    <div class="stat-value">₹<%= String.format("%.2f", balance) %></div>
                </div>
                
                <form action="transfer.jsp" method="post" class="transaction-form">
                    <div class="form-group">
                        <label for="recipient">Recipient Username</label>
                        <input type="text" id="recipient" name="recipient" 
                               placeholder="Enter recipient's username" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="amount">Transfer Amount (₹)</label>
                        <input type="number" id="amount" name="amount" 
                               placeholder="Enter amount" step="0.01" min="0.01" required>
                    </div>
                    
                    <input type="submit" value="🔄 Transfer Now">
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
