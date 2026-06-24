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

// Get account number
ResultSet r1 = st.executeQuery(
"select accno from accounts where username='"+user+"'");

int acc = 0;

if(r1.next())
{
    acc = r1.getInt("accno");
}

int totalDeposit = 0;
int totalWithdraw = 0;
int count = 0;

String type = request.getParameter("type");
String typeDisplay = "All Time";

String query = "select * from transactions where accno="+acc;

if(type != null)
{
    if(type.equals("daily")) {
        query += " and date(timestamp) = curdate()";
        typeDisplay = "Daily";
    }
    else if(type.equals("weekly")) {
        query += " and yearweek(timestamp,1) = yearweek(curdate(),1)";
        typeDisplay = "Weekly";
    }
    else if(type.equals("monthly")) {
        query += " and month(timestamp)=month(curdate()) and year(timestamp)=year(curdate())";
        typeDisplay = "Monthly";
    }
    else if(type.equals("annual")) {
        query += " and year(timestamp)=year(curdate())";
        typeDisplay = "Annual";
    }
}

ResultSet rs = st.executeQuery(query);

while(rs.next())
{
    count++;
    if(rs.getString("type").equals("deposit"))
        totalDeposit += rs.getInt("amount");
    else
        totalWithdraw += rs.getInt("amount");
}

int net = totalDeposit - totalWithdraw;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction Report - Bank Portal</title>
    <link rel="stylesheet" href="styles.css?v=2025">
    <script>
        function printReport() {
            window.print();
        }
    </script>
</head>
<body>
    <div class="container report-container">
        <h2>Transaction Report</h2>
        <p style="text-align: center; color: #666; margin-bottom: 20px;">
            <%= typeDisplay %> Report | Account Holder: <strong><%= user %></strong>
        </p>

        <div class="report-summary">
            <div class="summary-item">
                <strong>Total Transactions:</strong>
                <span class="amount"><%= count %></span>
            </div>

            <div class="summary-item">
                <strong>Total Deposited:</strong>
                <span class="amount deposit">₹ <%= totalDeposit %></span>
            </div>

            <div class="summary-item">
                <strong>Total Withdrawn:</strong>
                <span class="amount withdraw">₹ <%= totalWithdraw %></span>
            </div>

            <div class="summary-item">
                <strong>Net Balance Change:</strong>
                <span class="amount net">₹ <%= net %></span>
            </div>
        </div>

        <div class="print-button">
            <button onclick="printReport()">Print Report</button>
        </div>

        <div class="back-link">
            <a href="transactions.jsp">← Back to Transactions</a>
        </div>
    </div>
</body>
</html>