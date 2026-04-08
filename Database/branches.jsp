<% String sub="View Branches";%>
<%@ include file="aheader.jsp"%>

<%@ page  import="java.sql.*" import="databaseconnection.*" import="details.*" %>

<%
try{
	Connection con = databasecon.getconnection();
Statement st=con.createStatement();

ResultSet rs=st.executeQuery("SELECT * FROM  branch  order by id ");
%>
<table cellspacing="10" id="tab">
<tr><th>Branch Id<th>B'Name<th>Area<th>City<th>View Locaiton<th>Blood Availability
<%
//rs=st.executeQuery("SELECT * FROM  temp order by v7");
while(rs.next())
{
%>
<tr><td><%=rs.getString(1)%><td><%=rs.getString("name")%><td><%=rs.getString("area")%><td><%=rs.getString("city")%>

<td><a href="#" onclick="window.open('view2.jsp?lat=<%=rs.getString("latitude")%>&&lon=<%=rs.getString("longitude")%>', 'newwindow', 'width=750, height=600'); return false;">ViewLocation</a>

<td><a href="aviewbbank.jsp?id=<%=rs.getString("email")%>" target="_blank">View</a>
<%}


}
catch(Exception e)
{
e.printStackTrace();
	}


%>
</table>
<br><br><br><br>
	<%@ include file="footer.jsp"%>
