<%@ page   import="databaseconnection.*" %>
<%@ page   import="CT.*" %>
<%@ page import="java.io.*,java.sql.*"%>
<% String sub="Send Request";%>

<%@ include file="uheader.jsp"%>


 <form name="reg" action="request2.jsp" method="get"   name="pwForm" >
				
    <h2>Send Request to donors</h2>	
		
                  <%
                                                       String id=request.getParameter("message");
                                                       if(id!=null )
                                                       {
                                                               out.println("<font color='red' size=+2><blink>Request Sent to donors.. </font><br></h3>");
                                                       }
													  %>
			
			<table  ALIGN="CENTER" id="tab" width="50%">
				<tr><td  >
				Required Blood:
					<select name="blood" required class="form-control">
						<option value="ap" >A+</option>
						<option value="an">A-
						<option value="bp" >B+
						<option value="bn">B-
					<option value="op" >O+
						<option value="onn">O-
					<option value="abp" >AB+
						<option value="abn">AB-

					</select>
										
				
										
				<tr>
				<td >
				Need for: <input type="text" name="needfor" required class="form-control">
				<tr>
				<td >
								Name: <input type="text" name="name" value="<%=session.getAttribute("username")%>" required class="form-control">
				<tr>
				<td >
								Email: <input type="text" name="email" value="<%=session.getAttribute("useremail")%>" required class="form-control">
				<tr>
				<td >
								Phone: <input type="text" name="ph" required class="form-control">
				<tr>
				<td >
								Location <input type="text" name="loc" required class="form-control">
						<tr><td>
				<input type="submit" value="Send Request"  size="20" >

									
									</form>





		
						

		
					</form>			
					





				</table>
<br><br><br>

   

<%@ include file="footer.jsp"%>