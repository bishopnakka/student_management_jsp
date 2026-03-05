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
        display: flex;flex-direction: column;gap:10px;justify-content: center;align-items: center;flex-wrap:wrap;
        height: 100vh;background:linear-gradient(60deg,skyblue,green);
        }
        form{
        display: flex;flex-direction: column;gap:15px;justify-content: center;align-items: center;
        border:0px solid black;padding:20px;background-color: lightgreen;font-size:18px;border-radius:5px;
        box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
        }
        input{
        height: 25px;border:2px solid green;border-radius:5px;
        }
        a{
        text-decoration: none;height:25px;border:none;background-color: orange;margin-left:500px;padding:5px;
        }

</style>
<body>
<div class="content"><h1 style="color:white">Registration Page</h1></div>

<div>
<form>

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

try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/management","root","bishop3");
	PreparedStatement ps= c.prepareStatement("insert into students values(?,?,?,?,?,?)");
    ps.setInt(1, Integer.parseInt(request.getParameter("sid")));
	ps.setString(2, request.getParameter("name"));
	ps.setString(3,request.getParameter("email"));
	ps.setString(4,request.getParameter("pass"));
	ps.setString(5,request.getParameter("number"));
	ps.setString(6,request.getParameter("choice"));
	
	int a=ps.executeUpdate();
	System.out.println(a+" <h1>row inserted</h1>");
} catch (Exception e) {
	e.printStackTrace();
}

%>

</body>
</html>