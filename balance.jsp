<%@ page import="java.sql.*" %>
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
ResultSet rs = st.executeQuery(
"select balance from accounts where username='"+user+"'");

if(rs.next())
{
%>

<h2 align=center>Your Current Balance is : 
<%= rs.getInt("balance") %>
</h2>

<%
}
%>

<center>
<a href="dashboard.jsp">Back to Dashboard</a>
</center>