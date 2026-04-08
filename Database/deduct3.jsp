<%@ page   import="databaseconnection.*" %>
<%@ page   import="CT.*" %>
<%@ page import="java.io.*,java.sql.*"%>
<% String sub="Donating";%>

<%@ include file="bheader.jsp"%>

	<style>
fieldset {
  background-color: #eeeeee;
}

legend {
  background-color: gray;
  color: white;
  padding: 5px 10px;
}

input {
  margin: 5px;
}
</style> 	

 <form name="reg" action="deduct4.jsp" method="get"   name="pwForm" >
					                  <%
                                                       String id=request.getParameter("id");
                                                       if(id!=null&&id.equals("succ") )
                                                       {
                                                               out.println("<blink><h2>Your details are updated!</font></h2><br>");
                                                       }
													   else {%>
												
                                               <%}%>

				
					<fieldset>
    <legend>User Details</legend>	

<%

String name="", email="", ph="",blood="";
email=request.getParameter("email");

Connection con=databasecon.getconnection();
	Statement st = con.createStatement();
		
	String query = "select * from donor where email='"+email+"' ";
	System.out.println("query==="+query);
	ResultSet rs=st.executeQuery(query);
	boolean b=true;
	if(rs.next())
	{
		b=false;
	name=rs.getString("name");
		ph=rs.getString("phone");
			blood=rs.getString("blood");
	}

			%>			
			
			
			<table  ALIGN="CENTER" width="">
			<tr><td align="right" bgcolor="#cad5ff">
				Name:<td bgcolor="#cad5ff">

						<input type="text" required   name="name"  value="<%=name%>"   size="50" >
					
			<tr><td align="right" bgcolor="#cad5ff">
				Email<td bgcolor="#cad5ff">

						<input type="text" required   name="email"  value="<%=email%>"   size="50" >
					
			<tr><td align="right" bgcolor="#cad5ff">
				Contact:<td bgcolor="#cad5ff">

						<input type="text" required   name="ph"  value="<%=ph%>"   size="50" >

			

<tr><td align="right" bgcolor="#cad5ff">
				Blood:<td bgcolor="#cad5ff">
<h5>
					<select name="blood" class="control" required>
						<option value="ap" >A+</option>
						<option value="an">A-
						<option value="bp" >B+
						<option value="bn">B-
					<option value="op" >O+
						<option value="onn">O-
					<option value="abp" >AB+
						<option value="abn">AB-

					</select>
										
			<tr><td align="right" bgcolor="#cad5ff">
				Units Required:<td bgcolor="#cad5ff">

						<input type="number" required   name="qua" min="1"  size="50" >
				
										
				<tr><td align="right" bgcolor="#cad5ff">
				<td bgcolor="#cad5ff">
						
				<input type="submit" value="Transfer"  size="20" >
									
									</form>


							<tr><td  ><td  >	


		
						

		
					</form>			
					





				</table>
<br><br><br>
					</fieldset>
   

<%@ include file="footer.jsp"%>