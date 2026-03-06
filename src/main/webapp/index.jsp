<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>

<style>

body{
    margin:0;
    padding:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(120deg,#89f7fe,#66a6ff);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    text-align:center;
    background:white;
    padding:40px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h1{
    font-size:20px;
    margin-bottom:10px;
}

button{
    padding:10px 25px;
    border:none;
    border-radius:5px;
    background:#007BFF;
    margin-bottom:20px;
}

button:hover{
    background:#0056b3;
}

a{
    text-decoration:none;
    color:white;
    font-size:16px;
}

</style>

</head>

<body>

<div class="container">

<h1>If you are customer click on signup</h1>
<button><a href="signup.jsp">Signup</a></button>

<h1>If you are admin click on login</h1>
<button><a href="adminlogin.jsp">Login</a></button>

</div>

</body>
</html>