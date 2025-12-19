  var slideIndex = 0;
carousel();
function carousel() {
  var i;
  var x = document.getElementsByClassName("mySlides");
  for (i = 0; i < x.length; i++) {
    x[i].style.display = "none";
  }
  slideIndex++;
  if (slideIndex > x.length) {slideIndex = 1}
  x[slideIndex-1].style.display = "block";
  setTimeout(carousel, 2000);
}
document.addEventListener('DOMContentLoaded', function() {
    let decrementButton = document.getElementById('decrement');
    let incrementButton = document.getElementById('increment');
    let valueElement = document.getElementById('value');

    let value = 1;
    decrementButton.addEventListener('click', function() {
   if(value>0)
        value--;
        valueElement.textContent = value;
    });

    incrementButton.addEventListener('click', function() {
        value++;
        valueElement.textContent = value;
    });
});
let clkbtn = document.querySelector(".orderbtn");
clkbtn.addEventListener('click',()=>{
    alert("Your Order has been placed");});
    valueElement.textContent = 0;