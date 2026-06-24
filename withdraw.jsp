<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String user = (String)session.getAttribute("user");

if(user==null)
{
    response.sendRedirect("login.html");
}

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/Collegeproject",
"root","Diyac1709");

Statement st = con.createStatement();

String amt = request.getParameter("amount");
String successMessage = "";
String errorMessage = "";

if(amt != null)
{
    try {
        int amount = Integer.parseInt(amt);

        ResultSet rs = st.executeQuery(
        "select balance, accno from accounts where username='"+user+"'");

        if(rs.next())
        {
            int bal = rs.getInt("balance");
            int acc = rs.getInt("accno");

            if(amount <= 0) {
                errorMessage = "Please enter a valid amount!";
            } else if(bal >= amount)
            {
                st.executeUpdate(
                "update accounts set balance = balance - "+amount+
                " where username='"+user+"'");

                st.executeUpdate(
                "insert into transactions(accno,type,amount) values("
                +acc+",'withdraw',"+amount+")");

                successMessage = "Amount ₹" + amount + " has been withdrawn successfully!";
            }
            else
            {
                errorMessage = "Insufficient Balance! Available: ₹" + bal;
            }
        }
    } catch(NumberFormatException e) {
        errorMessage = "Please enter a valid number!";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Withdraw - SecureBank</title>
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
                <div class="user-info">
                    <div class="user-avatar"><%= user.charAt(0) %></div>
                    <span><%= user %></span>
                </div>
            </div>
        </header>

        <main>
            <div class="container transaction-container">
                <h2>💸 Withdraw Amount</h2>

                <% if(!successMessage.isEmpty()) { %>
                    <div class="success-message"><%= successMessage %></div>
                <% } %>

                <% if(!errorMessage.isEmpty()) { %>
                    <div class="error-message"><%= errorMessage %></div>
                <% } %>

                <form method="get" class="transaction-form">
                    <div class="form-group">
                        <label for="amount">Amount (₹)</label>
                        <input type="text" id="amount" name="amount" placeholder="Enter amount to withdraw" required>
                    </div>
                    <input type="submit" value="🏧 Withdraw">
                </form>

                <div class="back-link">
                    <a href="dashboard.jsp">← Back to Dashboard</a>
                </div>
            </div>
        </main>

        <footer>
            <div class="footer-content">
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="dashboard.jsp">Dashboard</a></li>
                        <li><a href="transactions.jsp">Transactions</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Support</h4>
                    <ul>
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Contact Us</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Security</h4>
                    <ul>
                        <li><a href="#">Privacy Policy</a></li>
                        <li><a href="#">Terms of Service</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 SecureBank. All rights reserved.</p>
            </div>
        </footer>
    </div>
</body>
</html>