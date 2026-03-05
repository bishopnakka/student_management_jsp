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
        body{
        display: flex;flex-direction: column;gap:15px;justify-content: center;align-items: center;
        height: 100vh;background:linear-gradient(50deg,white,grey);
        }
        form{
        display: flex;flex-direction: column;gap:15px;justify-content: center;align-items: center;
        border:0px solid black;padding:20px;background-color:lightblue;border-radius: 5px;font-size: 18px;
        box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
        }
        input{
        height: 25px;border:2px solid green;border-radius: 5px;
        }
        a{
        text-decoration: none;height:25px;border:none;background-color: orange;margin-left:500px;padding:5px;
        }

</style>

<body>

<div><h1 style="color:black">Update Students</h1></div>

<div>
<form action="">

<div>
<label for="sid">ID</label>
<input type="number" name="sid" id="sid" placeholder="enter your id">
</div>

<div>
<label for="name">Name</label>
<input type="text" name="name" id="name" placeholder="enter your name">
</div>

<div>
<label for="email">Email</label>
<input type="email" name="email" id="email" placeholder="enter your email">
</div>

<div>
<label for="pass">Password</label>
<input type="password" name="pass" id="pass" placeholder="enter your password">
</div>

<div>
<label for="number">Contact</label>
<input type="text" name="number" id="number" placeholder="enter your mobile number">
</div>

<div>
<input type="radio" name="choice" id="select" value="male">
<label for="male">Male</label>

<input type="radio" name="choice" id="select" value="female">
<label for="female">Female</label>
</div>

<input type="submit">

</form>
</div>

<div><a href="view.jsp">Home Page</a></div>

<%
String sid = request.getParameter("sid");
String name = request.getParameter("name");
String email = request.getParameter("email");
String pass = request.getParameter("pass");
String number = request.getParameter("number");
String choice = request.getParameter("choice");
if (sid != null && !sid.isEmpty()) {
    Connection con = null;
    PreparedStatement ps = null;
try {
	
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/management","root","bishop3");
	ps= c.prepareStatement("update students set name=?,email=?,password=?,contact=?,gender=? where sid=?");
    
	ps.setString(1, name);
	ps.setString(2,email);
	ps.setString(3,pass);
	ps.setString(4,number);
	ps.setString(5,choice);
	ps.setInt(6, Integer.parseInt(sid));
	
	int a=ps.executeUpdate();
	
    if (a > 0) {
        out.println("<h3 style='color:green;'>Record updated successfully!</h3>");
    } else {
        out.println("<h3 style='color:orange;'>No record found with ID: "+sid+"</h3>");
    }
    ps.close();
    c.close();
	
} catch (Exception e) {
	e.printStackTrace();
}

}

%>

</body>
</html>