<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Owner Page</title>

<style>

body{
    margin:0;
    padding:0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(120deg, #ff9a9e, #fad0c4);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
    width:80%;
}

h1{
    text-align:center;
    margin-bottom:20px;
    color:#333;
}

table{
    width:100%;
    border-collapse:collapse;
    border-radius:10px;
    overflow:hidden;
}

th{
    background:#ff6f61;
    color:white;
    padding:12px;
    text-align:center;
    font-size:16px;
}

td{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:nth-child(even){
    background:#f9f9f9;
}

tr:hover{
    background:#ffe0db;
    transition:0.3s;
}

</style>

</head>
<body>

<div class="container">
    <h1>You are Owner!!!</h1>

    <table>
        <tr>
            <td><a href="addproduct.jsp">Add Products</a></td>
        </tr>
        <tr>
            <td><a href="delete.jsp">Delete Products</a></td>
        </tr>
        <tr>
            <td><a href="update.jsp">Update Products</a></td>
        </tr>
        <tr>
            <td><a href="displayid.jsp">Display Product By ID</a></td>
        </tr>
        <tr>
            <td><a href="display.jsp">Display All Products</a></td>
        </tr>
    </table>

</div>

</body>
</html>