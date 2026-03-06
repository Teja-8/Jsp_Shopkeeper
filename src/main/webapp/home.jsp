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
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #11998e, #38ef7d);
}

.container{
    background:#ffffff;
    padding:40px;
    width:320px;
    border-radius:20px;
    box-shadow:0 15px 35px rgba(0,0,0,0.2);
    text-align:center;
}

.container h2{
    margin-bottom:25px;
    color:#11998e;
}

.btn{
    display:block;
    width:100%;
    padding:12px;
    margin:12px 0;
    border:none;
    border-radius:10px;
    background:#11998e;
    color:white;
    font-size:16px;
    cursor:pointer;
    text-decoration:none;
    transition:0.3s;
}

.btn:hover{
    background:#0d7f73;
}
</style>

</head>
<body>

<div class="container">
    <h2>Home Page</h2>

    <a href="profile.jsp" class="btn">Profile</a>
    <a href="updateddisplay.jsp" class="btn">Display All</a>
    <a href="purchase_history.jsp" class="btn">Total Purchase</a>
    <a href="login.jsp" class="btn">Logout</a>
</div>

</body>
</html>