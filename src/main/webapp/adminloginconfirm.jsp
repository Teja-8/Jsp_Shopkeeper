<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial, Helvetica, sans-serif;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(120deg,#ff9a9e,#fad0c4);
}

.box{
    background:white;
    padding:40px;
    border-radius:12px;
    text-align:center;
    width:350px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

h2{
    color:#ff5e62;
}

button{
    margin-top:20px;
    padding:10px 20px;
    border:none;
    border-radius:6px;
    background:#ff5e62;
    color:white;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#ff3c41;
}

</style>

</head>

<body>

<div class="box">

<%
try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

String nm=request.getParameter("em");
String password=request.getParameter("pass");

PreparedStatement ps=con.prepareStatement(
"select * from admin where email=? and password=?");

ps.setString(1,nm);
ps.setString(2,password);

ResultSet rs=ps.executeQuery();

if(rs.next()){

    response.sendRedirect("adminhome.jsp");

}
else{
%>

<h2>Login Failed</h2>
<p>I think you are not admin</p>

<form action="adminlogin.jsp">
<button>Try Again</button>
</form>

<%
}

}
catch(Exception e){
out.println(e);
}
%>

</div>

</body>
</html>