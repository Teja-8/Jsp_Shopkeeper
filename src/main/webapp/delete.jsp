<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Product</title>

<style>
body{
    margin:0;
    padding:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #ff758c, #ff7eb3);
}

.container{
    background:white;
    padding:40px;
    width:350px;
    border-radius:15px;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
    text-align:center;
}

h2{
    margin-bottom:20px;
    color:#333;
}

label{
    font-weight:bold;
    display:block;
    margin-bottom:8px;
}

input{
    width:100%;
    padding:10px;
    margin-bottom:15px;
    border-radius:8px;
    border:1px solid #ccc;
}

input:focus{
    outline:none;
    border:1px solid #ff758c;
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    background:#ff758c;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#e84373;
}

.back-link{
    display:block;
    margin-top:15px;
    text-decoration:none;
    color:#ff758c;
    font-weight:bold;
}

.message{
    margin-top:15px;
    font-weight:bold;
}

.success{
    color:green;
}

.error{
    color:red;
}
</style>

</head>
<body>

<div class="container">
<h2>Delete Product</h2>

<form method="post">
<label>Enter Product ID</label>
<input type="text" name="pi" required>
<button class="btn">Delete</button>
</form>

<a href="adminhome.jsp" class="back-link">⬅ Back</a>

<%
String did=request.getParameter("pi");
if(did!=null){
    try{
        int id=Integer.parseInt(did);

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection(
        "jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

        PreparedStatement ps=con.prepareStatement(
        "delete from products where id=?");

        ps.setInt(1, id);
        int rs=ps.executeUpdate();

        if(rs>0){
%>
            <div class="message success">Product Deleted Successfully ✅</div>
<%
        } else {
%>
            <div class="message error">Product Not Found ❌</div>
<%
        }

        con.close();
    }
    catch(Exception e){
%>
        <div class="message error">Error: <%= e.getMessage() %></div>
<%
    }
}
%>

</div>

</body>
</html>