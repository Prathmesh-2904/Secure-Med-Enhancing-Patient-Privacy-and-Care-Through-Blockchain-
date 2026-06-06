
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page import="java.sql.*"%>
<%@ page import="com.connection.Dbconn"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="utf-8" />
<link rel="apple-touch-icon" sizes="76x76"
	href="assets/img/apple-icon.png">
<link rel="icon" type="image/png" href="assets/img/favicon.png">
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
<title>Healthcare </title>
<meta
	content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0, shrink-to-fit=no'
	name='viewport' />
<!--     Fonts and icons     -->
<link rel="stylesheet" type="text/css"
	href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700|Roboto+Slab:400,700|Material+Icons" />
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css">
<!-- CSS Files -->
<link href="assets/css/material-dashboard.css?v=2.1.1" rel="stylesheet" />
<!-- CSS Just for demo purpose, don't include it in your project -->
<link href="assets/demo/demo.css" rel="stylesheet" />
</head>

<body class="">
	<div class="wrapper ">
		<div class="sidebar" data-color="purple" data-background-color="white"
			data-image="assets/img/sidebar-1.jpg">

			<div class="logo">
				<a href="PatientProfile.jsp" class="simple-text logo-normal">
					Patient Profile </a>
			</div>
			<div class="sidebar-wrapper">
				<ul class="nav">
					<li class="nav-item  "><a class="nav-link"
						href="PatientProfile.jsp"> <i class="material-icons">dashboard</i>
							<p>Dashboard</p>
					</a></li>
					<li class="nav-item active "><a class="nav-link"
						href="ProfileUpdate.jsp"> <i class="material-icons">person</i>
							<p>User Profile</p>
					</a></li>
					<li class="nav-item "><a class="nav-link"
						href="ShowInsurancePatient.jsp"> <i class="material-icons">content_paste</i>
							<p>Show Insurance List</p>
					</a></li>
					<li class="nav-item "><a class="nav-link"
						href="UserShowInsurancePatient.jsp"> <i class="material-icons">content_paste</i>
							<p>Show Insurance History</p>
					</a></li>
					<li class="nav-item "><a class="nav-link"
						href="MedicineTracking.jsp"> <i class="material-icons">content_paste</i>
							<p>Medicine Tracking</p>
					</a></li>
				</ul>
			</div>
		</div>
		<div class="main-panel">
			<!-- Navbar -->
			<nav
				class="navbar navbar-expand-lg navbar-transparent navbar-absolute fixed-top ">
				<div class="container-fluid">
					<div class="navbar-wrapper">
						<%
							String pname = (String) session.getAttribute("pname");
						%>
						Welcome To <a style="color: red;" class="navbar-brand" href="#"><%=pname%></a>
					</div>
					<button class="navbar-toggler" type="button" data-toggle="collapse"
						aria-controls="navigation-index" aria-expanded="false"
						aria-label="Toggle navigation">
						<span class="sr-only">Toggle navigation</span> <span
							class="navbar-toggler-icon icon-bar"></span> <span
							class="navbar-toggler-icon icon-bar"></span> <span
							class="navbar-toggler-icon icon-bar"></span>
					</button>
					<div class="collapse navbar-collapse justify-content-end">

						<ul class="navbar-nav">

							<li class="nav-item dropdown"><a class="nav-link"
								href="#pablo" id="navbarDropdownProfile" data-toggle="dropdown"
								aria-haspopup="true" aria-expanded="false"> <i
									class="material-icons">person</i>
									<p class="d-lg-none d-md-block">Account</p>
							</a>
								<div class="dropdown-menu dropdown-menu-right"
									aria-labelledby="navbarDropdownProfile">
									<div class="dropdown-divider"></div>
									<a class="dropdown-item" href="Login">Log out</a>
								</div></li>
						</ul>
					</div>
				</div>
			</nav>
			<!-- End Navbar -->
			<div class="content">
				<div class="container-fluid">
					<div class="row">
						<div class="col-md-8">
							<div class="card">
								<div class="card-header card-header-primary">
									<h4 class="card-title">Edit Profile</h4>
									<p class="card-category">Complete your profile</p>
								</div>
								<%
									String email = (String) session.getAttribute("pemailid");
									//String pname=(String)session.getAttribute("pname");
									int flag=0;
									String First_Name="",Middle_Name="",Last_Name="",Birth_Of_Date="";
									try {

										Connection con = Dbconn.conn();
										String qury = "select * from tblmasterpatient where Email_ID='"
												+ email + "'";
										Statement stm = con.createStatement();
										ResultSet rs = stm.executeQuery(qury);

										if (rs.next()) {
											First_Name=rs.getString("First_Name");
											Middle_Name=rs.getString("Middle_Name");
											Last_Name=rs.getString("Last_Name");
											Birth_Of_Date=rs.getString("Birth_Of_Date");
											flag=1;
										} else {
											flag=2;
										}
									} catch (Exception e) {
										e.printStackTrace();
									}
								%>
								<div class="card-body" style="width:90%;text-align:middle;border:solid 2px;margin: 12px 0 0px 50px;">
									<form action="patientprofile" method="post">
										<%
									if(flag==1)
									{
									%>
										<div class="row">
											<div class="col-md-5">
												<div class="form-group">
													<label class="bmd-label-floating">Email address</label> <input
														type="text" class="form-control" name="email"
														value="<%=email%>">
												</div>
											</div>
											<div class="col-md-3">
												<div class="form-group"></div>
											</div>
											<div class="col-md-4">
												<div class="form-group"></div>
											</div>
										</div>
										<label class="bmd-label-floating" style="color: purple;">
											Full Name</label>
										<div class="row">
											<div class="col-md-5">
												<div class="form-group">
													<label class="bmd-label-floating">First Name</label> <input
														type="text" value="<%=First_Name%>"
														class="form-control" required="required"
														name="txtfirstname">
												</div>
											</div>
											<div class="col-md-3">
												<div class="form-group">
													<label class="bmd-label-floating">Middle Name</label> <input
														type="text" value="<%=Middle_Name%>" 
														class="form-control" required="required"
														name="txtmiddlename">
												</div>
											</div>
											<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Last Name</label> <input
														type="text" value="<%=Last_Name%>" class="form-control" required="required"
														name="txtlastname">
												</div>
											</div>
										</div>
										<label class="bmd-label-floating" style="color: purple;">
											Birth Date</label>
										<div class="row">
											<div class="col-md-5">
												<div class="form-group">
													<label class="bmd-label-floating">Birth Date</label> <input
														type="date" value="<%=Birth_Of_Date%>"
														class="form-control" required="required"
														name="Birth_Of_Date">
												</div>
											</div>
										</div>




										<input type="submit" name="submit"
											class="btn btn-primary pull-right" value="Update Profile">

										<div class="clearfix"></div>

										<%}
									else
									{
									
									%>
										<div class="row">
											<div class="col-md-5">
												<div class="form-group">
													<label class="bmd-label-floating">Email address</label> <input
														type="text" class="form-control" name="email"
														value="<%=email%>" readonly="readonly">
												</div>
											</div>
											<div class="col-md-3">
												<div class="form-group"></div>
											</div>
											<div class="col-md-4">
												<div class="form-group"></div>
											</div>
										</div>
										<label class="bmd-label-floating" style="color: purple;">
											Full Name</label>
										<div class="row">
											<div class="col-md-5">
												<div class="form-group">
													<label class="bmd-label-floating">First Name</label> <input
														type="text" class="form-control" required="required"
														name="txtfirstname">
												</div>
											</div>
											<div class="col-md-3">
												<div class="form-group">
													<label class="bmd-label-floating">Middle Name</label> <input
														type="text" class="form-control" required="required"
														name="txtmiddlename">
												</div>
											</div>
											<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Last Name</label> <input
														type="text" class="form-control" required="required"
														name="txtlastname">
												</div>
											</div>
										</div>
										<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Birth Date</label> <input
														type="text" class="form-control" required="required"
														name="Birth_Of_Date">
												</div>
											</div>
										</div>
										
										<!-- <label class="bmd-label-floating" style="color: purple;">
											Birth Date</label>
										<div class="row">
											<div class="col-md-4">

												<div class="form-group">
													<label class="bmd-label-floating">Day</label> <input
														type="date" class="form-control" required="required"
														name="txtdd">
												</div>
											</div>
											<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Month</label> <input
														type="date" class="form-control" required="required"
														name="txtmm">
												</div>
											</div>
											<div class="col-md-4">
												<div class="form-group">
													<label class="bmd-label-floating">Year</label> <input
														type="date" class="form-control" required="required"
														name="txtyy">
												</div>
											</div> -->

										</div>





										<input type="submit" name="submit"
											class="btn btn-primary pull-right" value="Update Profile">

										<div class="clearfix"></div>

										<%} %>
									</form>
								</div>
							</div>
						</div>

					</div>
				</div>
			</div>
		</div>
	</div>
	<script src="assets/js/core/jquery.min.js"></script>
	<script src="assets/js/core/popper.min.js"></script>
	<script src="assets/js/core/bootstrap-material-design.min.js"></script>
	<script src="assets/js/plugins/perfect-scrollbar.jquery.min.js"></script>
	<!-- Plugin for the momentJs  -->
	<script src="assets/js/plugins/moment.min.js"></script>
	<!--  Plugin for Sweet Alert -->
	<script src="assets/js/plugins/sweetalert2.js"></script>
	<!-- Forms Validations Plugin -->
	<script src="assets/js/plugins/jquery.validate.min.js"></script>
	<!-- Plugin for the Wizard, full documentation here: https://github.com/VinceG/twitter-bootstrap-wizard -->
	<script src="assets/js/plugins/jquery.bootstrap-wizard.js"></script>
	<!--	Plugin for Select, full documentation here: http://silviomoreto.github.io/bootstrap-select -->
	<script src="assets/js/plugins/bootstrap-selectpicker.js"></script>
	<!--  Plugin for the DateTimePicker, full documentation here: https://eonasdan.github.io/bootstrap-datetimepicker/ -->
	<script src="assets/js/plugins/bootstrap-datetimepicker.min.js"></script>
	<!--  DataTables.net Plugin, full documentation here: https://datatables.net/  -->
	<script src="assets/js/plugins/jquery.dataTables.min.js"></script>
	<!--	Plugin for Tags, full documentation here: https://github.com/bootstrap-tagsinput/bootstrap-tagsinputs  -->
	<script src="assets/js/plugins/bootstrap-tagsinput.js"></script>
	<!-- Plugin for Fileupload, full documentation here: http://www.jasny.net/bootstrap/javascript/#fileinput -->
	<script src="assets/js/plugins/jasny-bootstrap.min.js"></script>
	<!--  Full Calendar Plugin, full documentation here: https://github.com/fullcalendar/fullcalendar    -->
	<script src="assets/js/plugins/fullcalendar.min.js"></script>
	<!-- Vector Map plugin, full documentation here: http://jvectormap.com/documentation/ -->
	<script src="assets/js/plugins/jquery-jvectormap.js"></script>
	<!--  Plugin for the Sliders, full documentation here: http://refreshless.com/nouislider/ -->
	<script src="assets/js/plugins/nouislider.min.js"></script>
	<!-- Include a polyfill for ES6 Promises (optional) for IE11, UC Browser and Android browser support SweetAlert -->
	<script
		src="https://cdnjs.cloudflare.com/ajax/libs/core-js/2.4.1/core.js"></script>
	<!-- Library for adding dinamically elements -->
	<script src="assets/js/plugins/arrive.min.js"></script>
	<!--  Google Maps Plugin    -->
	<script src="https://maps.googleapis.com/maps/api/js?key=YOUR_KEY_HERE"></script>
	<!-- Chartist JS -->
	<script src="assets/js/plugins/chartist.min.js"></script>
	<!--  Notifications Plugin    -->
	<script src="assets/js/plugins/bootstrap-notify.js"></script>
	<!-- Control Center for Material Dashboard: parallax effects, scripts for the example pages etc -->
	<script src="assets/js/material-dashboard.js?v=2.1.1"
		type="text/javascript"></script>
	<!-- Material Dashboard DEMO methods, don't include it in your project! -->
	<script src="assets/demo/demo.js"></script>
</body>

</html>
