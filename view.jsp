<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
      body{
      display: flex;justify-content: center;align-items: center;gap:10px;flex-direction: column;height:100vh;
      background: linear-gradient(45deg,white,lime);
      }
      .box{
      display: flex;justify-content: center;align-items: center;gap:10px;flex-direction: column;box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
      }
      a{
      height:50px;width:400px;border:0px solid black;text-decoration: none;
      }
      button{
      height:50px;width:400px;background-color: blue;padding:10px;color:white;font-size:20px;border-radius:3px;
      }
      button:hover{
      background-color:lightblue;border-radius:5px;color:black;
      }
      
</style>

<body>
<div><h1 style="color:orange">Student Management Page</h1></div>
<div class="box">
<a href="register.jsp"><button>register student</button></a>

<a href="update.jsp"><button>update student</button></a>

<a href="delete.jsp"><button>delete student</button></a>

<a href="studentTable.jsp"><button>student Table</button></a>
</div>
</body>
</html>