<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Signup</title>

<style>

body{
    margin:0;
    padding:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(120deg,#84fab0,#8fd3f4);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    background:white;
    padding:40px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
    text-align:center;
    width:320px;
}

h1{
    font-size:22px;
    margin-bottom:20px;
}

input{
    width:90%;
    padding:10px;
    margin:8px 0;
    border-radius:5px;
    border:1px solid #ccc;
}

input:focus{
    border-color:#4CAF50;
    outline:none;
}

button{
    width:95%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:5px;
    background:#4CAF50;
    color:white;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#2e8b57;
}

a{
    text-decoration:none;
    color:#007BFF;
    font-weight:bold;
}

a:hover{
    text-decoration:underline;
}

</style>

</head>

<body>

<div class="container">

<h1>Customer Signup</h1>

<form action="signupconfirm.jsp" method="post">
<input type="text" placeholder="Enter Name" name="nm"><br>
<input type="text" placeholder="Enter Mobile Number" name="mn"><br>
<input type="text" placeholder="Enter Email" name="em"><br>
<input type="password" placeholder="Enter Password" name="pass"><br>
<button>Signup</button>
</form>

<h3>If you have an account</h3>
<a href="login.jsp">Click here to Login</a>

</div>

</body>
</html>