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
<title>Display Product</title>

<style>
body{
    margin:0;
    padding:0;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #ff9a9e, #fad0c4);
}

.container{
    background:white;
    padding:35px;
    width:420px;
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
    text-align:left;
}

input{
    width:100%;
    padding:10px;
    border-radius:8px;
    border:1px solid #ccc;
    margin-bottom:15px;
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

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th{
    text-align:left;
    padding:10px;
    background:#ff758c;
    color:white;
    width:45%;
}

td{
    padding:10px;
    border-bottom:1px solid #ddd;
}

.message{
    margin-top:15px;
    font-weight:bold;
    color:red;
}

.back-link{
    display:block;
    margin-top:20px;
    text-decoration:none;
    color:#ff758c;
    font-weight:bold;
}
</style>

</head>
<body>

<div class="container">
<h2>Display Product</h2>

<form method="get">
<label>Enter Product ID</label>
<input type="text" name="pi" required>
<button class="btn">Display</button>
</form>

<%
String uid=request.getParameter("pi");
if(uid!=null){
    try{
        int pid=Integer.parseInt(uid);

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection(
        "jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

        PreparedStatement ps=con.prepareStatement(
        "select * from products where id=?");

        ps.setInt(1, pid);
        ResultSet rs=ps.executeQuery();

        if(rs.next()){
%>

<table>
<tr>
    <th>Product ID</th>
    <td><%= rs.getInt("id") %></td>
</tr>
<tr>
    <th>Product Name</th>
    <td><%= rs.getString("name") %></td>
</tr>
<tr>
    <th>Product Brand</th>
    <td><%= rs.getString("brand") %></td>
</tr>
<tr>
    <th>Product Cost</th>
    <td>₹ <%= rs.getDouble("cost") %></td>
</tr>
<tr>
    <th>Product Quantity</th>
    <td><%= rs.getInt("quantity") %></td>
</tr>
</table>

<%
        } else {
%>
            <div class="message">Product Not Found ❌</div>
<%
        }

        con.close();
    }
    catch(Exception e){
%>
        <div class="message">Error: <%= e.getMessage() %></div>
<%
    }
}
%>

<a href="adminhome.jsp" class="back-link">⬅ Back</a>

</div>

</body>
</html>