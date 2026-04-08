<% String sub="View updates";%>

<%@ include file="aheader.jsp"%>



<%@ page  import="java.sql.*" import="databaseconnection.*" %>

	<% 
				String uid=(String)session.getAttribute("driverid");

					%>

					<h2 class="h3-w3l">View Updates</h2> 



<div class="contact_wthreerow agileits-w3layouts">
			
				<div class="col-md-12 w3l_contact_form">
				<br>
				<table class="table table-striped">
					<thead>
						<tr>
							<th># ID</th>
			
							<th>Driver ID & Name</th>
								<th>Vehicle details</th>
							<th  width="40%">Update</th>
							<th>Date & Time</th>

						</tr>
					</thead>
					<tbody>

					<% 
					  String sql = "select * from updates order by id desc ";
					  Connection conn = databasecon.getconnection();


						// Creating a PreparedStatement object
						PreparedStatement pst = conn.prepareStatement(sql);

						// Executing the SQL query
						ResultSet rs= pst.executeQuery();
					
						while(rs.next()){
						%>
						<tr><td><%=rs.getString(1)%>
					
						<td><%=rs.getString(2)%> & <%=rs.getString("name")%>
						<td><%=rs.getString("vehicleid")%> & <%=rs.getString("vehiclenum")%>
						
						<td>
						<% if(rs.getString("stz").equals("new"))
							{
						%>
						
						<img src="assets/images/new.gif" width="57" height="36" border="0" alt="">
						<%
						}	
						%>
						<%=rs.getString("update_text")%>
						<td><%=rs.getString("date_time")%>

					
						<%
							}	
						%>
					</table>
						
						<%
						 pst = conn.prepareStatement(sql);

						// Executing the SQL query
						pst.executeUpdate("update updates set stz='done'");

					%>
						</div>

						
						
						</div>
						</div>
					
				
<%@ include file="footer.jsp"%>