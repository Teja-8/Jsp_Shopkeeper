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
<title>Purchase History</title>

<style>

body{
margin:0;
padding:0;
font-family:Arial;
background:linear-gradient(to right,#36d1dc,#5b86e5);
}

.container{
width:80%;
margin:40px auto;
text-align:center;
}

h2{
color:white;
margin-bottom:30px;
}

table{
width:100%;
background:white;
border-collapse:collapse;
border-radius:10px;
overflow:hidden;
}

th{
background:#5b86e5;
color:white;
padding:12px;
}

td{
padding:10px;
border-bottom:1px solid #ddd;
}

tr:hover{
background:#f2f2f2;
}

.back{
margin-top:20px;
padding:10px 20px;
background:white;
border:none;
border-radius:5px;
text-decoration:none;
color:#5b86e5;
font-weight:bold;
}

</style>

</head>
<body>

<div class="container">

<h2>Purchase History</h2>

<table>

<tr>
<th>ID</th>
<th>Product ID</th>
<th>Product Name</th>
<th>Product Cost</th>
<th>Purchase Date</th>
</tr>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3307/jsp_jdbc","root","root");

PreparedStatement ps = con.prepareStatement(
"select * from purchase_history");

ResultSet rs = ps.executeQuery();

while(rs.next())
{

%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getInt("product_id")%></td>
<td><%=rs.getString("product_name")%></td>
<td>₹ <%=rs.getDouble("product_cost")%></td>
<td><%=rs.getString("purchase_date")%></td>
</tr>

<%

}

con.close();

}
catch(Exception e)
{
out.println(e);
}

%>

</table>

<br>

<a class="back" href="updateddisplay.jsp">Back to Products</a>

</div>

</body>
</html>