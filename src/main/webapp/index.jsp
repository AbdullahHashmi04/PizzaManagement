<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pizza App</title>
</head>
<style>
    body{
        margin: 0;
        padding: 0;
        font-family:  sans-serif;
    }
    input[type="text"], input[type="email"], input[type="tel"] {
    margin-right :40px;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 3px;
    box-sizing: border-box;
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
        margin-left :550px;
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
  		  margin-left :600px;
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
    .slide-image{
        margin-left: 100px;
    }
    .container{
        margin: 25px 50px 75px 50px;
        font-style: oblique;
        border-top: 5px solid #03AED2;
    }
    .menu-container{
        display: flex;
        justify-content: space-around;
    }
    .fit-image{
        object-fit: cover;
        border-radius: 20px;
    }
    .feature-logo{
        color: #2A629A;
    }
    .flavoursection{
        margin-top: 20px;
    }
    .firstmenu{
        width: 200px;
        background-color: #F8F9FA;
        height: 350px;
        border: 2px solid black;
        border-radius:20px;
        font-family: sans-serif;
    }
    h3{
        padding-left: 7px;
    }
    #menunewprice1{
        padding-left:200px;
    }
    #menunewprice2{
        padding-left: 180px;
    }
    #menunewprice3{
        padding-left: 194px;
    }
    #menunewprice4{
        padding-left: 150px;
    }
    b{
        margin-left: 7px;
    }
    .newprice{
        color: #2A629A;
    }
    .price{
        color: red;
        text-decoration: line-through;
    }
    .sizelogo{
        color: #2A629A;
    }
    .importantinfo{
        font-size: 12px;
        color: #898989;
    }
    .btn{
        background-color: #03AED2;
        color: white;
        font-weight: bold;
        width: 190px;
        height: 30px;
        margin-left: 5px;
        border-radius: 12px;
        cursor: pointer;
    }
    .firstmenu:hover{
        transform: scale(1.1);
    }
    .btn:hover{
        background-color: white;
        color: #03AED2;
    }
    .description{
        font-size: 12px;
        color: #898989;
        height: 20px;
        width: 190px;
        -webkit-box-orient: vertical;
    -webkit-line-clamp: 3;
    display: -webkit-box;
    max-height: 58px;
    min-height: 40px;
    overflow: hidden;
    padding-inline: 7px;
    cursor: pointer;
    text-overflow: ellipsis;
    }
    .orderbtn{
        background-color: #03AED2;
        margin-left : 100px;
        color: white;
        width: 130px;
        height: 30px;
        border-radius: 12px;
        cursor: pointer;
    }
    .orderbtn:hover{
    color: #03AED2;
    background-color : white;
    transform: scale(1.1);
    }
    .newcontainer{
    display: flex;
    margin-top : 40px;
    }
    .button{
        height: 30px;
        width: 30px;
        border: none;
        margin-right: 10px;
        margin-left: 10px;
        background-color: #03AED2;
        border-radius: 20px;
        cursor: pointer;
    }
    .value{
        margin-top: 5px;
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
<body>
    <header>
    <div id="navbar">
        <a href="index.jsp" id="nav-logo">Order Pizza</a>
<!--         <div class="nav-links">
        <a href="" style="text-decoration: none;" class="nav-align">MENU</a>
        <a href="" style="text-decoration: none;" class="nav-align">DEALS </a>
        <a href="" style="text-decoration: none;" class="nav-align">STORES</a>
        <a href="" style="text-decoration: none;" class="nav-align">ALLIANCES </a>
    </div> -->

</div>
</header>
    <marquee id="marquee" direction="right">You can order your favourite pizza from Order Pizza :) </marquee>
          <div class="container">
<!--     <main>
        <section class="slide-image">
             <a href=""> <img class="mySlides" src="download.jpg"></a> 
             <a href=""></a> <img class="mySlides" src="download (1).jpg"></a> 
             <a href=""> <img class="mySlides" src="download (2).jpg"></a> 
             <a href=""> <img class="mySlides" src="download (3).jpg"></a> 
            </section>
   </main>
             -->
             
             
             <h2 class="feature-logo">Pizza Flavours: </h2>
<div class="menu-container">
            <div class="firstmenu">
                <img src="chickentikka.jpg" height="165px" width="200px" alt="picture" class="fit-image">
                <h3>Chicken Tikka</h3>
                <b>From</b>
               <span class="newprice"><b>2.99$</b></span> 
               <span><b class="price">5.99$</b></span> 
              <p class="description"> Tikka chunks, onion & green peppers.</p>
              
            </div>
            <div class="firstmenu">
                <img src="BBqChicken.jpg" height="165px" width="200px" alt="picture"  class="fit-image">
                <h3>BBQ Chicken</h3>
                <b>From</b>
                <span class="newprice"><b >2.99$</b></span> 
                <span><b class="price">5.99$</b></span> 
                <p class="description">Spicy chicken chunks & onions topped with BBQ sauce</p>
            
            </div>
            <div class="firstmenu">
                <img src="supercheese.jpg" height="165px" width="200px" alt="picture"  class="fit-image">
                <h3>Super Cheese</h3>
                <b>From</b>
                <span class="newprice"><b>2.99$</b></span> 
                <span><b class="price">5.99$</b></span>
                <p class="description">Cheese and cheese with some more cheese</p> 
               
            </div>
            <div class="firstmenu">
                <img src="Italiano.jpg" height="165px" width="200px" alt="picture"  class="fit-image">
                <h3>Italiano</h3>
                <b>From</b>
                <span class="newprice"><b>2.99$</b></span>
                <span><b class="price">5.99$</b></span> 
                <p class="description">Pepperoni, mushrooms & beef</p>
               
            </div>
            <div class="firstmenu">
                <img src="Periperi.jpg" height="165px" width="200px" alt="picture"  class="fit-image">
                <h3>Peri Peri</h3>
                <b>From</b>
                <span class="newprice"><b>2.99$</b></span> 
                <span><b class="price">5.99$</b></span> 
                <p class="description">Peri Peri Chicken, Onions, tomatoes & green pepper topped with Peri Peri Sauce</p>
                
            </div>
            <div class="firstmenu">
                <img src="chickensupreme.jpg" height="165px" width="200px" alt="picture"  class="fit-image">
                <h3>Chicken Supreme</h3>
                <b>From</b>
              <span class="newprice">  <b>2.99$</b></span>
              <span><b class="price">5.99$</b></span> 
              <p class="description">New Loaded Pizza with Ten Topping Chicken Tikka, Peri Peri Chicken, Chicken Sausages, black olives, jalapeños, green chilis, onions & green peppers.​</p>
            
            </div>
</div>


            <form action="OrderServlet" method="POST" onsubmit="alert('Order has been placed');">
            
                <section>
                <h1 class="feature-logo">Pizza Features: </h1>
                <Label for="">Pizza we offer: </Label>
                <input type="radio" id="type1" name="pizzaType" class="pizza-type" value="basicflavour" checked>
                <label for="type1"> Basic Flavour </label>
                <input type="radio" id="type2" name="pizzaType" class="pizza-type" value="favouriteflavour">
                <label for="type2"> Favourite Flavour </label>
                <input type="radio" id="type3" name="pizzaType" class="pizza-type" value="premiumflavour">
                <label for="type3">Premium Flavour </label>
            </section>
            
            <section class="flavoursection">
            	<label for="flavours">Flavour we offer:</label>
				<select id="flavours" name="pizzaFlavour">
  					<option value="tikka">Chicken Tikka</option>
  					<option value="bbq" >BBQ Chicken</option>
  					<option value="cheese" >Super Cheese</option>
  					<option value="italiano">Italiano </option>
  					<option value="periperi">Peri Peri </option>
  					<option value="supreme">Chicken Supreme </option>
  				</select>
  			</section>

		<div>
			<h2 class="sizelogo">Choose size: </h2>
			<p class="importantinfo">(Small)</p>
			<hr>
			
			<input type="radio" name="pizzasize" value="Small" id="size1" checked>
			<label for="size1">Small</label >
			<span id="menunewprice1" ><b>2.99$</b></span>
			<span class="price"><b>5.99$</b></span><br><br>

			<input type="radio" name="pizzasize" value="Medium" id="size2">
			<label for="size2">Medium</label>
			<span id="menunewprice2"><b>3.99$</b></span>
			<span class="price"><b>6.99$</b></span><br><br>
			
			<input type="radio" name="pizzasize" value="Large" id="size3">
			<label for="size3">Large</label>
			<span id="menunewprice3"><b>4.99$</b></span>
			<span class="price"><b>7.99$</b></span><br><br>
			
			
			<input type="radio" name="pizzasize" value="Extra Large"  id="size4">
			<label for="size4">Extra Large</label>
			<span id="menunewprice4"><b>5.99$</b></span>
			<span class="price"><b>8.99$</b></span><br><br>
        </div>
        
        <div class="crustpizza">
            <h2 class="sizelogo"> Select Crust: </h2>
            <p class="importantinfo">(select only one)</p><hr>
            <input type="radio" name="pizzatossed" value="handtossed" id="tossed" required checked>
            <label for="tossed">Hand Tossed</label><br><br>
            <input type="radio" name="pizzatossed" value="panned" id="pan" required>
            <label for="pan">Pan</label>
        </div>
        <br><h2 class="sizelogo">User Information:  </h2><hr>
        <div class="newcontainer">
         	 <label for="fullname">Full Name:</label>
            	<input type="text" id="fullname" name="fullname" required>
            
             <label for="phone">Phone Number:</label>
            	<input type="tel" id="phone" name="phone" required>
            	
            	     
           	 <label for="addres">Address:</label>
            	<input type="text" id="address" name="address" required>
            
            	<span>
            <button class="orderbtn" type="submit"><b>Place order</b></button>
       	     	</span>
       	 </div>
     </form>
      </div>
        <footer>2024 ORDER SYSTEM. All Rights Reserved.</footer>
        <script>
        document.querySelector(".orderbtn").addEventListener('click', ()=> {
            setTimeout(function() {
                window.reload();
            }, 2000);
        });
        </script>
</body>
</html>