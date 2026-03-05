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
        height: 100vh;background:linear-gradient(45deg,white,red);
        }
        form{
        display: flex;flex-direction: column;gap:15px;justify-content: center;align-items: center;
        border:0px solid black;padding:20px;background-color:white;border-radius: 5px;font-size: 18px;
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
<div><h1>Delete Student By Id</h1></div>
<form action="delete.jsp">

<div>
<label for="sid">Id</label>
<input type="number" name="sid" placeholder="enter id" id="sid">
</div>
<input type="submit">

</form>

<div><a href="view.jsp">Home Page</a></div>

<%
String sid = request.getParameter("sid");

if (sid != null && !sid.isEmpty()) {
    Connection con = null;
    PreparedStatement ps = null;
try {
	
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/management","root","bishop3");
	ps= c.prepareStatement("delete from students where sid=?");
    
	ps.setInt(1, Integer.parseInt(sid));
	
	int a=ps.executeUpdate();
	
    if (a > 0) {
        out.println("<h3 style='color:green;'>Record deleted successfully!</h3>");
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