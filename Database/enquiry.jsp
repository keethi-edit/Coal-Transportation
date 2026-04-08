<%@ page   import="databaseconnection.*" %>
<%@ page   import="CT.*" %>
<%@ page import="java.io.*,java.sql.*"%>
<% String sub="Enquiry";%>

<%@ include file="uheader.jsp"%>


 <form name="reg" action="enquiry2.jsp" method="get"   name="pwForm" >
				
    <h2>Blood Enquiry</h2>	

			
			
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
						
				<input type="submit" value="Search"  size="20" >
									
									</form>





		
						

		
					</form>			
					





				</table>
<br><br><br>

   

<%@ include file="footer.jsp"%>