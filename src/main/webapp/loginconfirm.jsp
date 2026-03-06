<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Result</title>

<style>
body{
    margin:0;
    padding:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #667eea, #764ba2);
}

.container{
    background:white;
    padding:40px;
    width:380px;
    border-radius:15px;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
    text-align:center;
}

h2{
    margin-bottom:20px;
}

.success{
    color:green;
    font-weight:bold;
    font-size:18px;
}

.error{
    color:red;
    font-weight:bold;
    font-size:18px;
}

.btn{
    margin-top:20px;
    padding:10px 20px;
    border:none;
    border-radius:8px;
    background:#667eea;
    color:white;
    cursor:pointer;
    font-size:14px;
    transition:0.3s;
}

.btn:hover{
    background:#5a67d8;
}
</style>

</head>
<body>

<div class="container">

<%
try{
    String email=request.getParameter("emm");
    String password=request.getParameter("pwd");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

    PreparedStatement ps=con.prepareStatement(
    "select * from customer where email=? and password=?");

    ps.setString(1,email);
    ps.setString(2,password);

    ResultSet rs=ps.executeQuery();

    if(rs.next()){
%>
        <h2 class="success">Login Successful ✅</h2>
        <form action="home.jsp">
            <button class="btn">Go to Home</button>
        </form>
<%
    } else {
%>
        <h2 class="error">Wrong Credentials ❌</h2>
        <form action="login.jsp">
            <button class="btn">Try Again</button>
        </form>
<%
    }

    con.close();
}
catch(Exception e){
%>
    <h2 class="error">Error: <%= e.getMessage() %></h2>
<%
}
%>

<form action="signup.jsp">
    <button class="btn">Create Account</button>
</form>

</div>

</body>
</html>