<%@ Page Title="" Language="C#" MasterPageFile="./Employee_MasterPage.master" AutoEventWireup="true" CodeFile="Employee_HomePage.aspx.cs" Inherits="Employee_HomePage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<!-- Add the meta tags and title from the second page -->
    <!-- Add the meta tags and title from the second page -->
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sairam Ceramics</title>
    <meta name="keywords" content="">
    <meta name="description" content="">
    <meta name="author" content="">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link rel="stylesheet" href="css/responsive.css">
    <link rel="stylesheet" href="css/custom.css">
    <!-- jQuery (Load first) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Bootstrap JavaScript (Required for scrollspy) -->
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

<!-- Owl Carousel (Ensure it's available) -->
<script src="js/owl.carousel.min.js"></script>

<!-- Custom JS (Load last) -->
<script src="js/custom.js"></script>

    <script src="js/modernizr.js"></script>
    
<script>
    $(document).ready(function () {
        // Initially show all products
        $(".gallery-grid").show();

        // Filter button functionality
        $(".filter-button-group button").click(function (event) {
            event.preventDefault(); // Prevent default behavior

            var filterValue = $(this).attr("data-filter");

            if (filterValue === "*") {
                $(".gallery-grid").fadeIn(); // Show all items
            } else {
                $(".gallery-grid").fadeOut(200, function () { // First fade out all
                    $(".gallery-grid").filter(filterValue).fadeIn(200); // Then fade in the selected category
                });
            }
        });
    });
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

	<section id="home" class="main-banner">
		
		<div class="slider-new-2 owl-carousel owl-theme">
				
			<div class="item slider-screen">
				<div class="slider-img-full">
					<img src="uploads/slider-01.jpg" alt="" />
				</div>
				<div class="container">
					<div class="slider-content text-white">
						<div class="in-box">
							<h2>Tiles & Sanitary Ware</h2> 
                                <p>Explore a wide range of premium tiles and sanitary products for your home and office.</p>						
						</div>
					</div>
				</div>
			</div>	
			
			<div class="item slider-screen">
				<div class="slider-img-full">
					<img src="uploads/slider-02.jpg" alt="" />
				</div>
				<div class="container">
					<div class="slider-content text-white">
						<div class="in-box">
							<h2>Tiles & Sanitary Ware</h2> 
                                <p>Explore a wide range of premium tiles and sanitary products for your home and office.</p>
						</div>
					</div>
				</div>
			</div>
			
			<div class="item slider-screen">
				<div class="slider-img-full">
					<img src="uploads/slider-03.jpg" alt="" />
				</div>
				<div class="container">
					<div class="slider-content text-white">
						<div class="in-box">
							<h2>Tiles & Sanitary Ware</h2> 
                                <p>Explore a wide range of premium tiles and sanitary products for your home and office.</p>
                        </div>
					</div>
				</div>
			</div>
			
		</div>
		
	</section>
	
	

    <div id="about" class="section lb">
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-6">
                    <div class="message-box">                        
                       <h2>Welcome to Sairam Ceramics – Your Ultimate Tiles & Sanitary Ware Destination!</h2>  
                        <p>Discover a vast collection of premium tiles and sanitary products designed to enhance the beauty and functionality of your spaces. At Sairam Ceramics, we bring you the latest trends in tiles, bathroom fittings, and sanitary ware, ensuring quality, durability, and style for every project.</p>  
                        <p>Whether you’re renovating your home, designing a commercial space, or constructing a new project, we provide a seamless shopping experience with a wide range of designs, textures, and finishes to suit your needs.</p>  
                        <p>With our user-friendly platform, you can explore, compare, and order top-quality tiles and sanitary products effortlessly. Our commitment to excellence ensures that you get the best products at competitive prices, delivered right to your doorstep.</p>  

                        <ul>  
                          <li>Extensive collection of high-quality tiles and sanitary ware.</li>  
                          <li>Latest designs and innovative styles to match modern trends.</li>  
                          <li>Easy navigation and seamless shopping experience.</li>  
                          <li>Trusted by homeowners, interior designers, and builders.</li>  
                          <li>Reliable customer support and hassle-free delivery.</li>  
                        </ul>  

                        <p>Start exploring today and transform your spaces with Us!</p>
                    </div><!-- end messagebox -->
                </div><!-- end col -->

                <div class="col-md-6">
                    <div class="right-box-pro wow fadeIn">
                        <img src="uploads/about_04.jpg" alt="" class="img-fluid img-rounded">
                    </div><!-- end media -->
                </div><!-- end col -->
            </div><!-- end row -->
        </div><!-- end container -->
    </div><!-- end section -->
	
	<div class="section cont-box">
		<div class="container-fluid">
			<div class="row">
				<div class="col-lg-3 col-sm-6 col-xs-12">
					<div class="inner-cont-box">
						<i class="flaticon-projector-screen"></i>
						<h3 class="counter-number">1000+</h3>
						<h4>Tile designs</h4>
					</div>
				</div>
				
				
				<div class="col-lg-3 col-sm-6 col-xs-12">
					<div class="inner-cont-box">
						<i class="flaticon-idea"></i>
						<h3 class="counter-number">500+</h3>
						<h4>Ideas</h4>
					</div>
				</div>
				<div class="col-lg-3 col-sm-6 col-xs-12">
					<div class="inner-cont-box">
						<i class="flaticon-review"></i>
						<h3 class="counter-number">2500+</h3>
						<h4>Clients</h4>
					</div>
				</div>
			</div>
		</div>
	</div>

                      <!------------- Services ------------->


	<div id="services" class="section lb">
    <div class="container-fluid">
        <div class="section-title text-center">
            <h3>Our Services</h3>
            <p>Explore our wide range of services designed to help you create the perfect home with top-quality products and expert solutions.</p>
        </div><!-- end title -->

        <div class="row">
            <div class="col-md-4">
                <div class="services-inner-box">
                    <div class="ser-icon">
                        <i class="fa-solid fa-faucet"></i> <!-- Plumbing -->
                    </div>
                    <h2>Plumbing Solutions</h2>
                    <p>We provide high-quality plumbing materials, fittings, and fixtures to ensure a smooth and efficient water supply system for your home.</p>
                </div>
            </div><!-- end col -->

            <div class="col-md-4">
                <div class="services-inner-box">
                    <div class="ser-icon">
                        <i class="fa-solid fa-bolt"></i> <!-- Electrical -->
                    </div>
                    <h2>Electrical Supplies</h2>
                    <p>Get access to a variety of electrical products, including switches, lighting fixtures, cables, and more for a safe and efficient home setup.</p>
                </div>
            </div><!-- end col -->

            <div class="col-md-4">
                <div class="services-inner-box">
                    <div class="ser-icon">
                        <i class="fa-solid fa-border-all"></i> <!-- Tiles -->
                    </div>
                    <h2>Tiles & Flooring</h2>
                    <p>Choose from a wide range of tiles, marbles, and flooring solutions that add elegance and durability to your spaces.</p>
                </div>
            </div><!-- end col -->

            <div class="col-md-4">
                <div class="services-inner-box">
                    <div class="ser-icon">
                        <i class="fa-solid fa-shower"></i> <!-- Sanitary Ware -->
                    </div>
                    <h2>Sanitary Ware</h2>
                    <p>We offer top-quality sanitary products, including washbasins, faucets, showers, and bathroom accessories to enhance your home.</p>
                </div>
            </div><!-- end col -->

            <div class="col-md-4">
                <div class="services-inner-box">
                    <div class="ser-icon">
                        <i class="fa-solid fa-wrench"></i> <!-- Tools -->
                    </div>
                    <h2>Home Improvement Tools</h2>
                    <p>Find all the necessary tools and accessories for home improvement projects, from basic repairs to full renovations.</p>
                </div>
            </div><!-- end col -->

            <div class="col-md-4">
                <div class="services-inner-box">
                    <div class="ser-icon">
                        <i class="fa-solid fa-shield-alt"></i> <!-- Security -->
                    </div>
                    <h2>Home Security Systems</h2>
                    <p>Secure your home with the latest security solutions, including CCTV cameras, smart locks, and motion sensors for ultimate protection.</p>
                </div>
            </div><!-- end col -->
        </div><!-- end row -->
    </div><!-- end container -->
</div><!-- end section -->
 

             <!------------- Products ------------->
	
	<div id="products" class="section wb">
    <div class="container-fluid">
        <div class="section-title text-center">
            <h3>Our Products</h3>
            <p>Discover a premium collection of tiles, sanitary ware, and home improvement essentials, designed to elevate your living spaces.</p>
        </div><!-- end title -->

        <div class="gallery-menu row">
            <div class="col-md-12">
                <div class="button-group filter-button-group text-center">
                    <button class="hvr-rectangle-out" data-filter="*">All</button>
                    <button class="hvr-rectangle-out" data-filter=".tiles">Tiles</button>
                    <button class="hvr-rectangle-out" data-filter=".sanitary">Sanitary Ware</button>
                    <button class="hvr-rectangle-out" data-filter=".bathroom">Bathroom Accessories</button>
                    <button class="hvr-rectangle-out" data-filter=".kitchen">Kitchen Essentials</button>
                </div>
            </div>
        </div>

        <div class="gallery-list row">
            <div class="col-md-4 col-sm-6 gallery-grid tiles">
                <div class="gallery-single fix">
                    <img src="uploads/tiles-01.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Elegant Floor Tiles</h3>
                        <a href="uploads/tiles-01.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 col-sm-6 gallery-grid tiles">
                <div class="gallery-single fix">
                    <img src="uploads/tiles-02.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Designer Wall Tiles</h3>
                        <a href="uploads/tiles-02.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 col-sm-6 gallery-grid sanitary">
                <div class="gallery-single fix">
                    <img src="uploads/sanitary-01.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Modern Wash Basins</h3>
                        <a href="uploads/sanitary-01.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 col-sm-6 gallery-grid sanitary">
                <div class="gallery-single fix">
                    <img src="uploads/sanitary-02.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Luxury Faucets</h3>
                        <a href="uploads/sanitary-02.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 col-sm-6 gallery-grid bathroom">
                <div class="gallery-single fix">
                    <img src="uploads/bathroom-01.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Premium Showers</h3>
                        <a href="uploads/bathroom-01.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 col-sm-6 gallery-grid bathroom">
                <div class="gallery-single fix">
                    <img src="uploads/bathroom-02.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Bathroom Accessories</h3>
                        <a href="uploads/bathroom-02.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 col-sm-6 gallery-grid kitchen">
                <div class="gallery-single fix">
                    <img src="uploads/kitchen-01.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Modular Kitchen Accessories</h3>
                        <a href="uploads/kitchen-01.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 col-sm-6 gallery-grid kitchen">
                <div class="gallery-single fix">
                    <img src="uploads/kitchen-02.jpg" class="img-fluid" alt="Image">
                    <div class="img-overlay">
                        <h3>Elegant Sink Designs</h3>
                        <a href="uploads/kitchen-02.jpg" data-rel="prettyPhoto[gal]" class="hoverbutton global-radius"><i class="fa fa-picture-o"></i></a>
                    </div>
                </div>
            </div>

        </div><!-- end row -->
    </div><!-- end container -->
</div><!-- end section -->	

<script>
    $(document).ready(function () {
        // Initially show all products
        $(".gallery-grid").show();

        // Filter button functionality
        $(".filter-button-group button").click(function (event) {
            event.preventDefault(); // Prevent default behavior

            var filterValue = $(this).attr("data-filter");

            if (filterValue === "*") {
                $(".gallery-grid").fadeIn(); // Show all items
            } else {
                $(".gallery-grid").fadeOut(200, function () { // First fade out all
                    $(".gallery-grid").filter(filterValue).fadeIn(200); // Then fade in the selected category
                });
            }
        });
    });
</script>


</asp:Content>

