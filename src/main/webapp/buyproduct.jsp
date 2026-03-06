<%@page import="java.sql.*"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3307/jsp_jdbc?user=root&&password=root");

PreparedStatement ps = con.prepareStatement(
"select quantity,name,cost from products where id=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

if(rs.next()){

int quantity = rs.getInt("quantity");
String name = rs.getString("name");
double cost = rs.getDouble("cost");

if(quantity > 0){

// reduce quantity
PreparedStatement ps2 = con.prepareStatement(
"update products set quantity = quantity - 1 where id=?");

ps2.setInt(1,id);
ps2.executeUpdate();

// add purchase history
PreparedStatement ps3 = con.prepareStatement(
"insert into purchase_history(product_id,product_name,product_cost,purchase_date) values(?,?,?,now())");

ps3.setInt(1,id);
ps3.setString(2,name);
ps3.setDouble(3,cost);

ps3.executeUpdate();

out.println("<h2>Product Purchased Successfully</h2>");

}
else{
out.println("<h2>Product Out Of Stock</h2>");
}

}
%>

<br><br>

<a href="updateddisplay.jsp">Back to Products</a>

<br><br>

<a href="purchase_history.jsp">View Purchase History</a>

<%
}
catch(Exception e){
out.println(e);
}
%>