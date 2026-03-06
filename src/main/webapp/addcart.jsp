<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add To Cart</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial;
    background:linear-gradient(to right,#ff9966,#ff5e62);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.box{
    background:white;
    padding:40px;
    border-radius:10px;
    text-align:center;
    box-shadow:0 10px 20px rgba(0,0,0,0.2);
}

button{
    margin:10px;
    padding:10px 20px;
    border:none;
    border-radius:6px;
    cursor:pointer;
}

.buy{
    background:#28a745;
    color:white;
}

.back{
    background:#007bff;
    color:white;
}

</style>

</head>
<body>

<div class="box">

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

String pid = request.getParameter("id");

if(pid != null){

int id = Integer.parseInt(pid);

PreparedStatement ps = con.prepareStatement(
"select * from products where id=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

if(rs.next()){

String name = rs.getString("name");
double cost = rs.getDouble("cost");

PreparedStatement ps2 = con.prepareStatement(
"insert into cart(product_id,product_name,product_cost) values(?,?,?)");

ps2.setInt(1,id);
ps2.setString(2,name);
ps2.setDouble(3,cost);

ps2.executeUpdate();

%>

<h2>Product Added To Cart Successfully</h2>

<!-- BUY BUTTON -->
<form action="buyproduct.jsp">
<input type="hidden" name="id" value="<%=id%>">
<button class="buy">Buy Product</button>
</form>

<!-- BACK BUTTON -->
<form action="updateddisplay.jsp">
<button class="back">Back To Products</button>
</form>

<%

}

}

con.close();

}
catch(Exception e){
out.println(e);
}

%>

</div>

</body>
</html>