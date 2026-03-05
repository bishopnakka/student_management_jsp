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
      *{
      border:none;
      }
      body{display: flex;flex-direction: column;justify-content:center;align-items:center;flex-wrap:wrap;
      height:100vh;background:linear-gradient(60deg,white,brown);
      }
     form{
     display: flex;flex-direction: column;gap:15px;background-color:white;padding:20px;border-radius:10px;
     font-size: 18px;box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
     }
     input{
     height:25px;border:2px solid brown;
     }
</style>
<body>
<div><h1>Login Page</h1></div>

<form action="index.jsp" method="post">

<div>
<label for="email">Email</label>
<input type="text" name="email" placeholder="enter your mail">
</div>

<div>
<label for="email">Password</label>
<input type="password" name="pass" placeholder="enter your password">
</div>

<input type="submit">
</form>


<%  

        String email=request.getParameter("email");
		String pass=request.getParameter("pass");
if(email !=null && pass != null){		
try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/management","root","bishop3");
	PreparedStatement ps= c.prepareStatement("select * from students where email=? and password=?");
    
	ps.setString(1,email);
	ps.setString(2,pass);
	
	ResultSet rs=ps.executeQuery();
	
	if(rs.next()){
		out.println("<h1 style=\"color:green;text-align:center\">login successfull</h1>");
		response.sendRedirect("view.jsp");
	}else{
		out.println("<h1 style=\"color:red;text-align:center\">login failed</h1>");
		
	}
	
} catch (Exception e) {
	e.printStackTrace();
}

}
%>

</body>
</html>