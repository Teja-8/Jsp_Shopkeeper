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
<title>Update Product</title>

<style>
body{
    margin:0;
    padding:0;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #667eea, #764ba2);
}

.container{
    background:white;
    padding:35px;
    width:380px;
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
    margin-top:10px;
    text-align:left;
}

input{
    width:100%;
    padding:10px;
    margin-top:5px;
    border-radius:8px;
    border:1px solid #ccc;
}

input:focus{
    outline:none;
    border:1px solid #667eea;
}

.btn{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:8px;
    background:#667eea;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#5a67d8;
}

.back-link{
    display:block;
    margin-top:15px;
    text-decoration:none;
    color:#667eea;
    font-weight:bold;
}

.message{
    margin-top:15px;
    font-weight:bold;
    color:red;
}
</style>

</head>
<body>

<div class="container">
<h2>Update Product</h2>

<!-- Search Product Form -->
<form method="get">
<label>Enter Product ID</label>
<input type="text" name="id" required>
<button class="btn">Search</button>
</form>

<%
String id=request.getParameter("id");
if(id!=null){
    try{
        int uid=Integer.parseInt(id);

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection(
        "jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

        PreparedStatement ps=con.prepareStatement(
        "select * from products where id=?");
        ps.setInt(1, uid);

        ResultSet rs=ps.executeQuery();

        if(rs.next()){
%>

<hr>

<form action="updateconfirm.jsp" method="post">
<input type="hidden" name="id" value="<%= rs.getInt("id") %>">

<label>Name</label>
<input type="text" name="name" value="<%= rs.getString("name") %>" required>

<label>Brand</label>
<input type="text" name="brand" value="<%= rs.getString("brand") %>" required>

<label>Cost</label>
<input type="text" name="cost" value="<%= rs.getDouble("cost") %>" required>

<label>Quantity</label>
<input type="text" name="quantity" value="<%= rs.getInt("quantity") %>" required>

<button type="submit" class="btn">Update Product</button>
</form>

<%
        }else{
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