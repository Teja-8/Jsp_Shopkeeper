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
    font-family: Arial, Helvetica, sans-serif;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(120deg,#ff9a9e,#fad0c4);
}

.container{
    background:white;
    padding:40px;
    width:350px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

h2{
    margin-bottom:25px;
}

input{
    width:90%;
    padding:10px;
    margin:10px 0;
    border-radius:6px;
    border:1px solid #ccc;
    font-size:14px;
}

input:focus{
    outline:none;
    border-color:#ff5e62;
}

button{
    margin-top:15px;
    padding:10px 25px;
    border:none;
    background:#ff5e62;
    color:white;
    font-size:16px;
    border-radius:6px;
    cursor:pointer;
}

button:hover{
    background:#ff3c41;
}

a{
    text-decoration:none;
    color:#ff5e62;
    font-weight:bold;
}

p{
    margin-top:20px;
    font-size:14px;
}

</style>

</head>

<body>

<div class="container">

<h2>Admin Login</h2>

<form action="adminloginconfirm.jsp">
<input type="text" placeholder="Enter Email" name="em"><br>
<input type="password" placeholder="Enter Password" name="pass"><br>

<button>Login</button>
</form>

<p>If you are not owner come back 
<a href="index.jsp">Click here</a> to create</p>

</div>

</body>
</html>