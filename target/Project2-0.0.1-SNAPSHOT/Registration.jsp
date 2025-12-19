<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f0f0f0;
}
.container {
    width: 80%;
    margin: 0 auto;
    background-color: #ffffff;
    padding: 20px;
    border-radius: 5px;
}
label {
    display: block;
    margin-top: 10px;
}
input[type="text"], input[type="email"], input[type="date"], input[type="tel"], textarea {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 3px;
    box-sizing: border-box;
}
input[type="submit"] {
    background-color: #4CAF50;
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    margin-top: 10px;
}
input[type="submit"]:hover {
    background-color:orange;
}
.error {
    color: red;
    margin-top: 10px;
}
#navbar{

    display: flex;
    background-color: white;
    height: 60px;
    padding-top: 10px;
    padding-left: 10px;
    position: sticky;
}
#nav-logo{
    color: #2A629A;
    font-size: 40px;
    text-decoration: none;
}
#marquee{
    background-color: #151515;
    color: white;
}
.nav-links{
    font-weight: bold;
    font-size: 18px;
    margin-left: 300px;
    margin-top: 20px;
    color: #222831;
}
.nav-image{
    height: 30px;
    width:  30px;
}
.nav-account{
    text-decoration: none;
    font-weight: bold; 
}
.nav-align{
    padding-right: 15px;
}
.nav-account-align{
    margin-left: 300px;
    margin-top: 10px;
}
    footer{
        color: white;
        height: 50px;
        background-color: #151515;
        justify-content: center;
        align-items: center;
        display: flex;
    }
</style>
</head>
<body>
<header>
<div id="navbar">
            <a href="index.jsp" id="nav-logo">Domino's</a>
            <div class="nav-links">
            <a href="" style="text-decoration: none;" class="nav-align">MENU</a>
            <a href="" style="text-decoration: none;" class="nav-align">DEALS </a>
            <a href="" style="text-decoration: none;" class="nav-align">STORES</a>
            <a href="" style="text-decoration: none;" class="nav-align">ALLIANCES </a>
        </div>
        <div class="nav-account-align">
        <a href="Registration.jsp"><img  src="download.png" alt="picture" class="nav-image"></a>
        <a href="Registration.jsp" class="nav-account">My Account</a>
        </div>
    </div>
    </header>
    <marquee id="marquee" direction="right">I'm on my way to build this website as it is beta version</marquee>
    <div class="container">
        <h1>User Registration Form</h1>
        <form action="/submit_registration" method="post">
            <label for="fullname">Full Name:</label>
            <input type="text" id="fullname" name="fullname" required>
            
            <label for="email">EmailAddress:</label>
            <input type="email" id="email" name="email" required>

            <label for="dob">Date of Birth:</label>
            <input type="date" id="dob" name="dob" required>

            <label for="phone">Phone Number:</label>
            <input type="tel" id="phone" name="phone" required>

            <label for="address">Mailing Address:</label>
            <textarea id="address" name="address" rows="4" cols="50" required></textarea>

            <label for="dietary_preferences">Dietary Preferences:</label>
            <input type="text" id="dietary_preferences" name="dietary_preferences">

            <label for="special_requirements">Special Requirements:</label>
            <textarea id="special_requirements" name="special_requirements" rows="4" cols="50"></textarea>

            <input type="checkbox" id="terms" name="terms" value="agree" required>
            <label for="terms">I agree to the terms and conditions of registration.</label>

            <input type="submit" value="Submit Registration">
        </form>
    </div>
        <footer> Thanks for using our website</footer>
</body>
</html>