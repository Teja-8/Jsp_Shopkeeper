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
<title>Display Products</title>

<style>
body{
    margin:0;
    padding:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #ff9966, #ff5e62);
}

.main{
    width:90%;
    margin:40px auto;
    text-align:center;
}

h2{
    color:white;
    margin-bottom:30px;
}

.card{
    width:450px;
    margin:20px auto;
    background:white;
    padding:20px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    text-align:left;
    padding:10px;
    background:#ff5e62;
    color:white;
    width:45%;
}

td{
    padding:10px;
    border-bottom:1px solid #ddd;
}

tr:last-child td{
    border-bottom:none;
}

.back-btn{
    margin-top:30px;
    padding:12px 25px;
    background:#ffffff;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    text-decoration:none;
    color:#ff5e62;
    font-weight:bold;
    transition:0.3s;
}

.back-btn:hover{
    background:#ffe5e5;
}
</style>

</head>
<body>

<div class="main">
<h2>All Products</h2>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con=DriverManager.getConnection(
        "jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

    PreparedStatement ps=con.prepareStatement("select * from products order by 2");
    ResultSet rs=ps.executeQuery();

    while(rs.next()){
        int id=rs.getInt(2);
        String name=rs.getString(1);
        String brand=rs.getString(3);
        Double cost=rs.getDouble(4);
        int quantity=rs.getInt(5);
%>

    <div class="card">
        <table>
            <tr>
                <th>Product ID</th>
                <td><%= id %></td>
            </tr>
            <tr>
                <th>Product Name</th>
                <td><%= name %></td>
            </tr>
            <tr>
                <th>Product Brand</th>
                <td><%= brand %></td>
            </tr>
            <tr>
                <th>Product Cost</th>
                <td>₹ <%= cost %></td>
            </tr>
            <tr>
                <th>Product Quantity</th>
                <td><%= quantity %></td>
            </tr>
        </table>
    </div>

<%
    }
    con.close();
}
catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>


</div>

</body>
</html>