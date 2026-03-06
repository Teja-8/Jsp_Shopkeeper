<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup Result</title>

<style>

body{
    margin:0;
    padding:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(120deg,#ff9a9e,#fad0c4);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    background:white;
    padding:40px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
    text-align:center;
    width:350px;
}

h1{
    font-size:20px;
    margin-top:20px;
}

button{
    padding:10px 25px;
    border:none;
    border-radius:5px;
    background:#007BFF;
    color:white;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#0056b3;
}

</style>

</head>
<body>

<div class="container">

<%
if(request.getMethod().equalsIgnoreCase("POST")){
String name=request.getParameter("nm");
String mobilestr=request.getParameter("mn");
String email=request.getParameter("em");
String password=request.getParameter("pass");

try{
	long mobile=Long.parseLong(mobilestr);

	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

	PreparedStatement ps=con.prepareStatement("insert into customer values (?,?,?,?)");
	ps.setString(1, email);
	ps.setString(2, name);
	ps.setLong(3, mobile);
	ps.setString(4, password);

	int rs=ps.executeUpdate();

	if(rs>0){
		out.println("<h2 style='color:green;'>Signup Successful! Your account is created.</h2>");
	}else{
		out.println("<h2 style='color:red;'>Signup Failed!</h2>");
	}

}
catch(Exception e){
	out.println("<h2 style='color:red;'>Error: "+e+"</h2>");
}
}
%>

<h1>If you want home page click below</h1>

<form action="home.jsp">
<button>Home Page</button>
</form>

</div>

</body>
</html>