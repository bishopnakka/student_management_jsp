<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>

<style>
body {height:100vh;display:flex;justify-content:center;align-items:center;flex-direction:column;
background: linear-gradient(45deg,white,black);
}
table {
 border:1px solid black;border-collapse: collapse; margin: 25px 0;font-family: sans-serif; box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
}
th, td {
  padding: 12px 15px;
  text-align: left;
  border-bottom: 1px solid #dddddd;
}
thead {
background-color: brown;font-size: 20px
}
tbody{
background-color: green;color:white;
}
a{
   text-decoration: none;height:25px;border:none;background-color: orange;padding:5px;
 }




</style>

<body>
<div><h1>Student Data Table</h1></div>
<div><a href="view.jsp">Home Page</a></div>
<table>
<thead>
		<tr>	
		<th>S.ID</th>
		<th>Name</th>
		<th>EMail</th>
		<th>Password</th>
		<th>Contact</th>
		<th>Gender</th>	
		</tr>
</thead>

<%

try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/management","root","bishop3");
	PreparedStatement ps= c.prepareStatement("select * from students");
	ResultSet rs=ps.executeQuery();
	
	while(rs.next()){
		%>
		
	<tbody>
		<tr>
		<th><%= rs.getInt(1)%></th>
		<th><%= rs.getString(2)%></th>
		<th><%= rs.getString(3)%></th>
		<th><%= rs.getString(4)%></th>
		<th><%= rs.getString(5)%></th>
		<th><%= rs.getString(6)%></th>
		</tr>
<% 
	}
} catch (Exception e) {
	e.printStackTrace();
}

%>
</tbody>	
</table>

</body>
</html>