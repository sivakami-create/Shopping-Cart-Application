<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>

<html>
<head>
<title>Shopping Cart</title>
</head>

<body>

<h2 align="center">Shopping Cart Application</h2>

<%
ArrayList<String> cart = (ArrayList<String>)session.getAttribute("cart");

if(cart == null)
{
    cart = new ArrayList<String>();
    session.setAttribute("cart", cart);
}

String action = request.getParameter("action");
String product = request.getParameter("product");

if(action != null)
{
    if(action.equals("Add") && product != null && !product.equals(""))
    {
        cart.add(product);
    }

    if(action.equals("Remove") && product != null)
    {
        cart.remove(product);
    }
}
%>

<form method="post">

Select Product :

<select name="product">
    <option>Laptop</option>
    <option>Mobile</option>
    <option>Keyboard</option>
    <option>Mouse</option>
    <option>Headphones</option>
</select>

<br><br>

<input type="submit" name="action" value="Add">

<input type="submit" name="action" value="Remove">

</form>

<hr>

<h3>Products in Cart</h3>

<table border="1" cellpadding="8">

<tr>
<th>S.No</th>
<th>Product</th>
</tr>

<%
int i = 1;

for(String item : cart)
{
%>

<tr>
<td><%= i++ %></td>
<td><%= item %></td>
</tr>

<%
}
%>

</table>

<br>

<b>Total Products : <%= cart.size() %></b>

</body>
</html>