<% String sub="Dataset Upload";%>

<%@ include file="aheader.jsp"%>
<br><br>

<%@ page   import="CT.XLToDB" %>


<%@ page  import="java.sql.*" import="databaseconnection.*" %>

<%

try{
Connection con1 = databasecon.getconnection();
Statement st1 = con1.createStatement();
st1.executeUpdate("delete from dataset")	;


}


catch(Exception e1)
{
out.println(e1.getMessage());
}

%>



<%
String file = request.getParameter("file");
System.out.println(file);

try
{

	XLToDB.insertRecords(file);
	
	}
catch(Exception e1)
{
out.println(e1);
}

%>
<h2>Data Uploaded from Excel.
<br><br><br><br><br><br><br>



<%@ include file="footer.jsp"%>