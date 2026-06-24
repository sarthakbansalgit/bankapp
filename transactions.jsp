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
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction History - Bank Portal</title>
    <link rel="stylesheet" href="styles.css?v=2025">
</head>
<body>
    <div class="container transaction-container">
        <h2>Transaction History</h2>

        <table class="transaction-table">
            <thead>
                <tr>
                    <th>Transaction ID</th>
                    <th>Type</th>
                    <th>Amount (₹)</th>
                    <th>Date & Time</th>
                </tr>
            </thead>
            <tbody>
                <%
                ResultSet rs = st.executeQuery(
                "select * from transactions where accno="+acc+" order by timestamp desc");

                int count = 0;
                while(rs.next())
                {
                    count++;
                    String type = rs.getString("type");
                %>
                <tr>
                    <td><%= rs.getInt("transid") %></td>
                    <td><%= rs.getString("type").toUpperCase() %></td>
                    <td class="transaction-amount">
                        <%= rs.getInt("amount") %>
                    </td>
                    <td><%= rs.getString("timestamp") %></td>
                </tr>
                <%
                }
                
                if(count == 0) {
                %>
                <tr>
                    <td colspan="4" class="no-transactions">
                        No transactions found
                    </td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>

        <div class="report-section">
            <p style="text-align: center; font-weight: 600; margin-bottom: 15px;">Generate Report</p>
            <form action="report.jsp" method="get">
                <div class="report-controls">
                    <select name="type" required>
                        <option value="">-- Select Report Type --</option>
                        <option value="daily">Daily</option>
                        <option value="weekly">Weekly</option>
                        <option value="monthly">Monthly</option>
                        <option value="annual">Annual</option>
                    </select>
                    <input type="submit" value="Generate Report">
                </div>
            </form>
        </div>

        <div class="back-link">
            <a href="dashboard.jsp">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>