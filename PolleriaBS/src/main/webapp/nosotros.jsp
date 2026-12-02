<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Sobre Nosotros</title>
	<link rel="stylesheet" type="text/css" href="css/mis_estilos.css">
	<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" type="text/css" href="css/responsive.css">
</head>
<body>
	<header class="header">
		<div class="logo-container">
			<a href="Index.jsp"> <img class="logo" src="imagenes/BRASA.jpeg"
				alt=" ">
			</a>
		</div>

		
		<div class="locations-container">
			<a href="locales.jsp"> LOCALES <img class="location-icon"
				src="imagenes/ubica.png" alt="">

			</a>
		</div>
		<div class="login-container">
    	<% if (session.getAttribute("u") != null) { %>
        	<div id="ingresado1">
	            <p> <strong> ${u.getNombre() } ${u.apellidoPat } ${u.apellidoMat }</strong></p>
	            <button class="nav-item active">
	                <a class="nav-link" href="crudUsu?btnAccion=logout"> Cerrar Sesión</a>
	            </button>
	            <span class="sr-only"></span>
        	</div>
    	<% } else { %>
	        <a href="login.jsp" id="ingreso1"> INGRESA O REGÍSTRATE 
	            <img class="login-icon" src="imagenes/user.png" alt="Ingresar o Registrarse">
	        </a>
    	<% } %>
		</div>

	</header>
    <h1 class="usuarioh1">SOBRE NOSOTROS</h1>
    <h2 class="texto2">Visión</h2>
    <p class="parrafo1">En Brasas y Sazón, nuestra visión es convertirnos en la pollería
     de referencia en el mercado de venta de pollos a la brasa en línea, reconocidos por 
     nuestro sazón único y auténtico. Aspiramos a ser la opción preferida de nuestros 
     clientes, brindándoles una experiencia de compra excepcional, con un servicio de 
     calidad, sabores deliciosos y opciones de personalización que superen sus expectativas. 
     Nuestra visión es ser sinónimo de sabor, comodidad y excelencia en la entrega de productos, 
     destacándonos como una marca de confianza y satisfacción para todos aquellos que disfrutan de un 
     auténtico pollo a la brasa.
    </p>
    
    <h2 class="texto2">Misión</h2>
    <p class="parrafo1">En Brasas y Sazón, nuestra misión es deleitar los paladares 
    de nuestros clientes con auténticos pollos a la brasa preparados con el sazón y 
    dedicación que nos caracteriza. Nos comprometemos a ofrecer un sistema de pedidos 
    en línea fácil y seguro, donde los clientes puedan personalizar sus pedidos y 
    recibirlos en la comodidad de sus hogares. Nuestro equipo se esforzará por brindar 
    un servicio excepcional y eficiente, garantizando la frescura y calidad de nuestros 
    productos en cada entrega. A través de la innovación constante, prácticas sostenibles 
    y un enfoque en la satisfacción del cliente, buscamos consolidar a Brasas y Sazón como 
    la mejor opción para aquellos que buscan disfrutar de la deliciosa y tradicional experiencia 
    de un pollo a la brasa.
    </p>
    
    
   	 	<div class="regreso2">
   	 	<a href="Index.jsp">
        <button class="view-more-button">REGRESAR</button>
    	</a>
		</div>
	
    <footer class="footer">
        <div class="disclaimer-bar">
            <p class="disclaimer-text">DISFRUTA DEL MEJOR POLLO A LA BRASA CUANDO GUSTES</p>
        </div>
        <div class="footer-container">
    		<div class="logofooter">
    		<a href="Index.jsp">
        	<img class="logofooter" src="imagenes/BRASA.png" alt=" ">
        	</a>
    	</div>
    	<div class="contact-bar">
        	<p class="contact-text">CONTÁCTANOS</p>
        	<p class="contact-info">Atención Delivery: Lima 12:00 pm. a 10:00 pm.</p>
        	<p class="contact-info">Central Lima: (01) 500 2551</p>
        	<p class="contact-info">Email: atencionalcliente@brasasysabor.com.pe</p>
    	</div>
		</div>

        <p>
           SÍGUENOS EN<br/></p>
           <div class="redes">
                <a href="https://www.facebook.com/" target="_blank"><img id="r1" src="imagenes/fb.png" alt="" /></a>
                <a href="https://www.instagram.com/" target="_blank"><img id="r2" src="imagenes/ig.png" alt="" /></a>
                <a href="https://www.twitter.com/" target="_blank"><img id="r3" src="imagenes/tw.png" alt="" /></a>
                <a href="https://www.youtube.com/" target="_blank"><img id="r4" src="imagenes/yt.png" alt="" /></a>
            </div>
           <p> 
           © 2023 BrasasySabor.com.pe - Todos los derechos reservados</br>
        </p>
    </footer>
</body>
</html>
<script src="js/carrusel.js"></script>