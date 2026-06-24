<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String uname = request.getParameter("username");
String pass = request.getParameter("password");
String confirm = request.getParameter("confirm");
String branchStr = request.getParameter("branchid");

String errorMsg = "";
boolean success = false;

try {
    if(branchStr == null || branchStr.isEmpty()) {
        errorMsg = "Please select a branch!";
    } else if(!pass.equals(confirm)) {
        errorMsg = "Passwords do not match!";
    } else if(pass.length() < 4) {
        errorMsg = "Password must be at least 4 characters long!";
    } else if(uname.length() < 3) {
        errorMsg = "Username must be at least 3 characters long!";
    } else {
        int branchid = Integer.parseInt(branchStr);

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/Collegeproject",
        "root","Diyac1709");

        Statement st = con.createStatement();

        // Check if username exists
        ResultSet checkUser = st.executeQuery(
        "select * from users where username='"+uname+"'");

        if(checkUser.next()) {
            errorMsg = "Username already exists! Please choose another.";
        } else {
            // Insert into users
            int i = st.executeUpdate(
            "insert into users values('"+uname+"','"+pass+"')");

            if(i>0)
            {
                // Generate new account number
                ResultSet rs = st.executeQuery("select max(accno) from accounts");

                int newAcc = 100;

                if(rs.next())
                {
                    newAcc = rs.getInt(1) + 1;
                }

                // Insert into accounts
                st.executeUpdate(
                "insert into accounts values("+newAcc+",'"+uname+"',"+branchid+",0)");

                success = true;
            }
            else
            {
                errorMsg = "Signup failed! Please try again.";
            }
        }
        con.close();
    }
} catch(Exception e) {
    errorMsg = "An error occurred: " + e.getMessage();
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up Result</title>
    <link rel="stylesheet" href="styles.css?v=2025">
</head>
<body>
    <div class="container">
        <% if(success) { %>
            <h2>Signup Successful!</h2>
            <div class="success-message">
                <p>Welcome <%= uname %>! Your account has been created successfully.</p>
                <p>You can now login with your credentials.</p>
            </div>
            <div class="back-link">
                <a href="login.html">🔓 Go to Login</a>
            </div>
        <% } else { %>
            <h2>❌ Signup Failed</h2>
            <div class="error-message"><%= errorMsg %></div>
            <div class="back-link">
                <a href="signup.html">← Go Back to Signup</a>
            </div>
        <% } %>
    </div>
</body>
</html>