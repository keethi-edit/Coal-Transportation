
<%@ page  import="java.sql.*" import="databaseconnection.*" %>



<%! String name, lname, addr, city, state, zip, tele, email, id, pwd;
	int i=0;
%>
<%


name=request.getParameter("name");
lname=request.getParameter("lname");
addr=request.getParameter("addr");


tele=request.getParameter("tele");
id=request.getParameter("id");
 email=request.getParameter("email");
pwd=request.getParameter("pwd");
String v=request.getParameter("vehicle");
String v2[]=v.split(":");

%>
<%
try{

Connection con = databasecon.getconnection();
Statement st=con.createStatement();

int q= st.executeUpdate("insert into driver(userid,name,lname,address,phone,email,password, vehicleid, vehiclenum) values('"+id+"','"+name+"','"+lname+"','"+addr+"','"+tele+"','"+email+"', '"+pwd+"', '"+v2[0]+"', '"+v2[1]+"')");

Statement st2=con.createStatement();

st2.executeUpdate("update vehicles set driver='"+id+"' where id='"+v2[0]+"' ");


if(q>0)
{

response.sendRedirect("adddriver.jsp?id="+email+"");


}
else
	response.sendRedirect("signup.jsp?message=fail");

}
catch(Exception e)
{
e.printStackTrace();
	}
%>
