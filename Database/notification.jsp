<% String sub="Requests";%>
	<%@ include file="dheader.jsp"%>

<%@ page  import="java.sql.*" import="databaseconnection.*" import="details.*" %>

<h2>Requests from users. </h2><br>

<marquee width="35%" direction="up" height="200%"  onmouseover="this.stop();"  onmouseout="this.start();">


<%
try{
Connection con = databasecon.getconnection();
Statement st=con.createStatement();
Statement st2=con.createStatement();
st2.executeUpdate("delete from temp");
ResultSet rs=st.executeQuery("SELECT * FROM  `request` order by sno limit 5  ");
while(rs.next())
{
%>
Need  <strong><%=rs.getString("blood")%> </strong>Blood Group<br>
Need for:   <%=rs.getString("needfor")%>,<br>
At:   <%=rs.getString("location")%>,<br>
Contact:  <%=rs.getString("name")%>,<br>
<%=rs.getString("email")%>,<%=rs.getString("phone")%>,<br>

<br><hr><br>
<%

}
%>
<br><br><br><br><br><br><br>
</marquee>

<%
}
catch(Exception e)
{
e.printStackTrace();
	}


%>
</table>


</marquee>
	<%@ include file="footer.jsp"%>