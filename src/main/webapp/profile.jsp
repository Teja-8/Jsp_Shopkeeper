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
<title>Customer Profiles</title>

<style>
body{
    margin:0;
    padding:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #8360c3, #2ebf91);
}

.main{
    width:90%;
    margin:40px auto;
}

h2{
    text-align:center;
    color:white;
    margin-bottom:30px;
}

.card{
    background:white;
    width:350px;
    padding:20px;
    margin:20px auto;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    transition:0.3s;
}

.card:hover{
    transform:scale(1.03);
}

.label{
    font-weight:bold;
    color:#8360c3;
}

.value{
    color:#333;
    margin-bottom:10px;
}
</style>

</head>
<body>

<div class="main">
<h2>Customer Profiles</h2>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con=DriverManager.getConnection(
        "jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

    PreparedStatement ps=con.prepareStatement("select * from customer");
    ResultSet rs=ps.executeQuery();

    while(rs.next()){
        String email=rs.getString(1);
        String password=rs.getString(2);
%>

    <div class="card">
        <div class="label">Email:</div>
        <div class="value"><%= email %></div>

        <div class="label">Password:</div>
        <div class="value"><%= password %></div>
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