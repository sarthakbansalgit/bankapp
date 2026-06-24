<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String u = request.getParameter("uname");
    String p = request.getParameter("pass");
    boolean loginSuccess = false;
    String errorMsg = "";

    try {
        if (u == null || u.isEmpty() || p == null || p.isEmpty()) {
            errorMsg = "Username and password are required.";
        } else {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/Collegeproject",
                "root", "Diyac1709");

            // Use PreparedStatement to prevent SQL injection
            String query = "SELECT * FROM users WHERE username = ? AND password = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, u);
            pst.setString(2, p);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // Store username in session
                session.setAttribute("user", u);

                // Fetch account number
                String query2 = "SELECT accno FROM accounts WHERE username = ?";
                PreparedStatement pst2 = con.prepareStatement(query2);
                pst2.setString(1, u);
                ResultSet rs2 = pst2.executeQuery();

                if (rs2.next()) {
                    int acc = rs2.getInt("accno");
                    session.setAttribute("accno", acc);
                }

                loginSuccess = true;
                pst2.close();
                pst.close();
                con.close();
            } else {
                errorMsg = "Invalid username or password. Please try again.";
                pst.close();
                con.close();
            }
        }
    } catch (ClassNotFoundException e) {
        errorMsg = "Database driver not found. Contact administrator.";
    } catch (SQLException e) {
        errorMsg = "Database connection failed. Please check credentials or try again later.";
    } catch (Exception e) {
        errorMsg = "An unexpected error occurred. Please try again.";
    }

    if (loginSuccess) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Failed</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            height: 100%;
            width: 100%;
            overflow-x: hidden;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .error-container {
            background: white;
            padding: 60px 40px;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            max-width: 500px;
            width: 100%;
            text-align: center;
            animation: slideInUp 0.6s ease-out;
        }

        .error-icon {
            width: 80px;
            height: 80px;
            background: #ff4757;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            font-size: 40px;
            color: white;
            box-shadow: 0 10px 30px rgba(255, 71, 87, 0.3);
        }

        .error-container h1 {
            font-size: 28px;
            color: #333;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .error-message {
            color: #666;
            font-size: 16px;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .back-link a {
            display: inline-block;
            padding: 14px 40px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.4);
        }

        .back-link a:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.6);
        }

        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">⚠️</div>
        <h1>Login Failed</h1>
        <div class="error-message"><%= errorMsg %></div>
        <div class="back-link">
            <a href="login.html">← Return to Login</a>
        </div>
    </div>
</body>
</html>