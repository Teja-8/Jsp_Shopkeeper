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
<title>Add Product</title>

<style>
body{
    margin:0;
    padding:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #36d1dc, #5b86e5);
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

input{
    width:100%;
    padding:10px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    font-size:14px;
}

input:focus{
    outline:none;
    border:1px solid #5b86e5;
}

.btn{
    width:100%;
    padding:12px;
    margin-top:10px;
    border:none;
    border-radius:8px;
    background:#5b86e5;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#3f6fd1;
}

.back-link{
    display:block;
    margin-top:15px;
    text-decoration:none;
    color:#5b86e5;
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
<h2>Add Product</h2>

<form method="post">
<input type="text" placeholder="Enter product name" name="pn" required>
<input type="text" placeholder="Enter product brand" name="pb" required>
<input type="text" placeholder="Enter product cost" name="pc" required>
<input type="text" placeholder="Enter product quantity" name="pq" required>
<button class="btn">Add Items</button>
</form>

<a href="adminhome.jsp" class="back-link">⬅ Back</a>

<%
String name=request.getParameter("pn");
if(name!=null){
    String brand=request.getParameter("pb");
    String productcost=request.getParameter("pc");
    String productquantity=request.getParameter("pq");
    try{
        double cost=Double.parseDouble(productcost);
        int quantity=Integer.parseInt(productquantity);

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con=DriverManager.getConnection(
        "jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

        PreparedStatement ps=con.prepareStatement(
        "insert into products(name,brand,cost,quantity) values(?,?,?,?)");

        ps.setString(1, name);
        ps.setString(2, brand);
        ps.setDouble(3, cost);
        ps.setInt(4, quantity);

        int rs=ps.executeUpdate();

        if(rs>0){
%>
            <div class="message success">Product Added Successfully ✅</div>
<%
        }else{
%>
            <div class="message error">Product Not Added ❌</div>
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