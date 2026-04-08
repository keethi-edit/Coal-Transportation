<% String sub="Donating";%>
<%@ include file="bheader.jsp"%>
	<body onload="initialize();">
<%@page import="java.sql.*,java.util.*,java.text.*"%>
<%@page import="databaseconnection.*"%>
                  <%
                                                       String message=request.getParameter("id");
                                                       if(message!=null && message.equalsIgnoreCase("fail"))
                                                       {
                                                               out.println("<script type=text/javascript>alert('No donor account available with this email id..')  </script>");
                                                       }
													    message=request.getParameter("message");
                                                       if(message!=null)
                                                       {
                                                               out.println("<script type=text/javascript>alert('Blood Transfer details are updated.. ')  </script>");
                                                       }
			    %>
<head>
<script type="text/javascript">
// google_dynamic_map.js file
// Map Initialize function

function initialize()
{
   document.getElementById("ifYes").style.visibility="hidden";
}
</script>
	<script>

function yesnoCheck() {

    if (document.getElementById('yesCheck').checked) {

        document.getElementById('ifYes').style.visibility = 'visible';
		document.getElementById("demo").textContent = "Yes";
    } else {
        document.getElementById('ifYes').style.visibility = 'hidden';
				document.getElementById("demo").textContent = "No";
    }
}
</script>
</head>
<form method="post" action="deduct2.jsp">
<table>
<tr><td>
<h3>Is registered user: </h3>	
<p id="demo" >No</p>
<br>Click swith if yes,<br>


<label class="switch" >
  <input type="checkbox" id="yesCheck"  name="check" onclick="yesnoCheck()"  >
  <span class="slider round" ></span>
</label>


<tr><td>
<div id="ifYes" >Enter user Email id: 
<input type='email' id='yes' name='email' class="form-control"  size=50/>
</div>
<tr><td><br>
<input type="submit" value="next >>" class="form-control">
</table>




</form>
<%@ include file="footer.jsp"%>
<BR><BR><BR><BR><BR><BR><BR><BR><BR><BR><BR>
