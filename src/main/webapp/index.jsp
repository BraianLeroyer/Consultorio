<%@page language="java" contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="jakarta.tags.core" %>

        <%@include file="WEB-INF/layouts/layout.jsp" %>

            <main class="main">

                <section id="hero" class="hero section">

                    <div id="hero-carousel" class="carousel slide carousel-fade" data-bs-ride="carousel"
                        data-bs-interval="5000">

                        <div class="carousel-item active">
                            <img src="<c:url value='/assets/img/hero-carousel/hero-carousel-1.jpg'/>" alt="">
                            <div class="container">
                                <h2>Welcome to Medicio</h2>
                                <a href="#about" class="btn-get-started">Read More</a>
                            </div>
                        </div>

                        <div class="carousel-item">
                            <img src="<c:url value='/assets/img/hero-carousel/hero-carousel-2.jpg'/>" alt="">
                            <div class="container">
                                <h2>At vero eos et accusamus</h2>
                                <p>Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit quo
                                    minus id quod maxime placeat facere possimus, omnis voluptas assumenda est, omnis
                                    dolor repellendus. Temporibus autem quibusdam et aut officiis debitis aut.</p>
                                <a href="#about" class="btn-get-started">Read More</a>
                            </div>
                        </div>

                        <div class="carousel-item">
                            <img src="<c:url value='/assets/img/hero-carousel/hero-carousel-3.jpg'/>" alt="">
                            <div class="container">
                                <h2>Temporibus autem quibusdam</h2>
                                <p>Beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit
                                    aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione
                                    voluptatem sequi nesciunt omnis iste natus error sit voluptatem accusantium.</p>
                                <a href="#about" class="btn-get-started">Read More</a>
                            </div>
                        </div>

                        <a class="carousel-control-prev" href="#hero-carousel" role="button" data-bs-slide="prev">
                            <span class="carousel-control-prev-icon bi bi-chevron-left" aria-hidden="true"></span>
                        </a>

                        <a class="carousel-control-next" href="#hero-carousel" role="button" data-bs-slide="next">
                            <span class="carousel-control-next-icon bi bi-chevron-right" aria-hidden="true"></span>
                        </a>

                        <ol class="carousel-indicators"></ol>

                    </div>
                </section>
                <!-- Featured Services Section -->
                <!-- Stats Section -->
                <section id="stats" class="stats section">

                    <div class="container" data-aos="fade-up" data-aos-delay="100">

                        <div class="row gy-4">

                            <div class="col-lg-3 col-md-6">
                                <div class="stats-item d-flex align-items-center w-100 h-100">
                                    <i class="fas fa-user-md flex-shrink-0"></i>
                                    <div>
                                        <span data-purecounter-start="0" data-purecounter-end="25"
                                            data-purecounter-duration="1" class="purecounter"></span>
                                        <p>Doctors</p>
                                    </div>
                                </div>
                            </div><!-- End Stats Item -->

                            <div class="col-lg-3 col-md-6">
                                <div class="stats-item d-flex align-items-center w-100 h-100">
                                    <i class="far fa-hospital flex-shrink-0"></i>
                                    <div>
                                        <span data-purecounter-start="0" data-purecounter-end="15"
                                            data-purecounter-duration="1" class="purecounter"></span>
                                        <p>Departments</p>
                                    </div>
                                </div>
                            </div><!-- End Stats Item -->

                            <div class="col-lg-3 col-md-6">
                                <div class="stats-item d-flex align-items-center w-100 h-100">
                                    <i class="fas fa-flask flex-shrink-0"></i>
                                    <div>
                                        <span data-purecounter-start="0" data-purecounter-end="8"
                                            data-purecounter-duration="1" class="purecounter"></span>
                                        <p>Research Labs</p>
                                    </div>
                                </div>
                            </div><!-- End Stats Item -->

                            <div class="col-lg-3 col-md-6">
                                <div class="stats-item d-flex align-items-center w-100 h-100">
                                    <i class="fas fa-award flex-shrink-0"></i>
                                    <div>
                                        <span data-purecounter-start="0" data-purecounter-end="150"
                                            data-purecounter-duration="1" class="purecounter"></span>
                                        <p>Awards</p>
                                    </div>
                                </div>
                            </div><!-- End Stats Item -->



                        </div>

                    </div>

                </section><!-- /Stats Section -->
                <!-- Tabs Section -->
                <section id="departments" class="tabs section">

                    <!-- Section Title -->
                    <div class="container section-title" data-aos="fade-up">
                        <h2>Departments</h2>
                        <p>Necessitatibus eius consequatur ex aliquid fuga eum quidem sint consectetur velit</p>
                    </div><!-- End Section Title -->

                    <div class="container" data-aos="fade-up" data-aos-delay="100">

                        <div class="row">
                            <div class="col-lg-3">
                                <ul class="nav nav-tabs flex-column">
                                    <li class="nav-item">
                                        <a class="nav-link active show" data-bs-toggle="tab"
                                            href="#tabs-tab-1">Cardiology</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" data-bs-toggle="tab" href="#tabs-tab-2">Neurology</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" data-bs-toggle="tab" href="#tabs-tab-3">Hepatology</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" data-bs-toggle="tab" href="#tabs-tab-4">Pediatrics</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="nav-link" data-bs-toggle="tab" href="#tabs-tab-5">Ophthalmologists</a>
                                    </li>
                                </ul>
                            </div>
                            <div class="col-lg-9 mt-4 mt-lg-0">
                                <div class="tab-content">
                                    <div class="tab-pane active show" id="tabs-tab-1">
                                        <div class="row">
                                            <div class="col-lg-8 details order-2 order-lg-1">
                                                <h3>Cardiology</h3>
                                                <p class="fst-italic">Qui laudantium consequatur laborum sit qui ad
                                                    sapiente dila parde sonata raqer a videna mareta paulona marka</p>
                                                <p>Et nobis maiores eius. Voluptatibus ut enim blanditiis atque harum
                                                    sint. Laborum eos ipsum ipsa odit magni. Incidunt hic ut molestiae
                                                    aut qui. Est repellat minima eveniet eius et quis magni nihil.
                                                    Consequatur dolorem quaerat quos qui similique accusamus nostrum rem
                                                    vero</p>
                                            </div>
                                            <div class="col-lg-4 text-center order-1 order-lg-2">
                                                <img src="assets/img/departments-1.jpg" alt="" class="img-fluid">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tab-pane" id="tabs-tab-2">
                                        <div class="row">
                                            <div class="col-lg-8 details order-2 order-lg-1">
                                                <h3>Neurology</h3>
                                                <p class="fst-italic">Qui laudantium consequatur laborum sit qui ad
                                                    sapiente dila parde sonata raqer a videna mareta paulona marka</p>
                                                <p>Ea ipsum voluptatem consequatur quis est. Illum error ullam omnis
                                                    quia et reiciendis sunt sunt est. Non aliquid repellendus itaque
                                                    accusamus eius et velit ipsa voluptates. Optio nesciunt eaque beatae
                                                    accusamus lerode pakto madirna desera vafle de nideran pal</p>
                                            </div>
                                            <div class="col-lg-4 text-center order-1 order-lg-2">
                                                <img src="assets/img/departments-2.jpg" alt="" class="img-fluid">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tab-pane" id="tabs-tab-3">
                                        <div class="row">
                                            <div class="col-lg-8 details order-2 order-lg-1">
                                                <h3>Hepatology</h3>
                                                <p class="fst-italic">Eos voluptatibus quo. Odio similique illum id
                                                    quidem non enim fuga. Qui natus non sunt dicta dolor et. In
                                                    asperiores velit quaerat perferendis aut</p>
                                                <p>Iure officiis odit rerum. Harum sequi eum illum corrupti culpa
                                                    veritatis quisquam. Neque necessitatibus illo rerum eum ut. Commodi
                                                    ipsam minima molestiae sed laboriosam a iste odio. Earum odit
                                                    nesciunt fugiat sit ullam. Soluta et harum voluptatem optio quae</p>
                                            </div>
                                            <div class="col-lg-4 text-center order-1 order-lg-2">
                                                <img src="assets/img/departments-3.jpg" alt="" class="img-fluid">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tab-pane" id="tabs-tab-4">
                                        <div class="row">
                                            <div class="col-lg-8 details order-2 order-lg-1">
                                                <h3>Pediatrics</h3>
                                                <p class="fst-italic">Totam aperiam accusamus. Repellat consequuntur
                                                    iure voluptas iure porro quis delectus</p>
                                                <p>Eaque consequuntur consequuntur libero expedita in voluptas. Nostrum
                                                    ipsam necessitatibus aliquam fugiat debitis quis velit. Eum ex
                                                    maxime error in consequatur corporis atque. Eligendi asperiores sed
                                                    qui veritatis aperiam quia a laborum inventore</p>
                                            </div>
                                            <div class="col-lg-4 text-center order-1 order-lg-2">
                                                <img src="assets/img/departments-4.jpg" alt="" class="img-fluid">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tab-pane" id="tabs-tab-5">
                                        <div class="row">
                                            <div class="col-lg-8 details order-2 order-lg-1">
                                                <h3>Ophthalmologists</h3>
                                                <p class="fst-italic">Omnis blanditiis saepe eos autem qui sunt debitis
                                                    porro quia.</p>
                                                <p>Exercitationem nostrum omnis. Ut reiciendis repudiandae minus. Omnis
                                                    recusandae ut non quam ut quod eius qui. Ipsum quia odit vero atque
                                                    qui quibusdam amet. Occaecati sed est sint aut vitae molestiae
                                                    voluptate vel</p>
                                            </div>
                                            <div class="col-lg-4 text-center order-1 order-lg-2">
                                                <img src="assets/img/departments-5.jpg" alt="" class="img-fluid">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>

                </section><!-- /Tabs Section -->



                <!-- Call To Action Section -->
                <section id="services" class="call-to-action section accent-background">

                    <div class="container">
                        <div class="row justify-content-center" data-aos="zoom-in" data-aos-delay="100">
                            <div class="col-xl-10">
                                <div class="text-center">
                                    <h3>In an emergency? Need help now?</h3>
                                    <p>Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu
                                        fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in
                                        culpa qui officia deserunt mollit anim id est laborum.</p>
                                    <a class="cta-btn" href="#appointment">Make an Appointment</a>
                                </div>
                            </div>
                        </div>
                    </div>

                </section><!-- /Call To Action Section -->

                <!-- Section Title -->

                <section id="doctors" class="doctors section light-background">

                    <!-- Section Title -->
                    <div class="container section-title" data-aos="fade-up">
                        <h2>Doctors</h2>
                        <p>Necessitatibus eius consequatur ex aliquid fuga eum quidem sint consectetur velit</p>
                    </div><!-- End Section Title -->

                    <div class="container">

                        <div class="row gy-4">

                            <div class="col-lg-3 col-md-6 d-flex align-items-stretch" data-aos="fade-up"
                                data-aos-delay="100">
                                <div class="team-member">
                                    <div class="member-img">
                                        <img src="assets/img/doctors/doctors-1.jpg" class="img-fluid" alt="">
                                        <div class="social">
                                            <a href=""><i class="bi bi-twitter-x"></i></a>
                                            <a href=""><i class="bi bi-facebook"></i></a>
                                            <a href=""><i class="bi bi-instagram"></i></a>
                                            <a href=""><i class="bi bi-linkedin"></i></a>
                                        </div>
                                    </div>
                                    <div class="member-info">
                                        <h4>Walter White</h4>
                                        <span>Chief Medical Officer</span>
                                    </div>
                                </div>
                            </div><!-- End Team Member -->

                            <div class="col-lg-3 col-md-6 d-flex align-items-stretch" data-aos="fade-up"
                                data-aos-delay="200">
                                <div class="team-member">
                                    <div class="member-img">
                                        <img src="assets/img/doctors/doctors-2.jpg" class="img-fluid" alt="">
                                        <div class="social">
                                            <a href=""><i class="bi bi-twitter-x"></i></a>
                                            <a href=""><i class="bi bi-facebook"></i></a>
                                            <a href=""><i class="bi bi-instagram"></i></a>
                                            <a href=""><i class="bi bi-linkedin"></i></a>
                                        </div>
                                    </div>
                                    <div class="member-info">
                                        <h4>Sarah Jhonson</h4>
                                        <span>Anesthesiologist</span>
                                    </div>
                                </div>
                            </div><!-- End Team Member -->

                            <div class="col-lg-3 col-md-6 d-flex align-items-stretch" data-aos="fade-up"
                                data-aos-delay="300">
                                <div class="team-member">
                                    <div class="member-img">
                                        <img src="assets/img/doctors/doctors-3.jpg" class="img-fluid" alt="">
                                        <div class="social">
                                            <a href=""><i class="bi bi-twitter-x"></i></a>
                                            <a href=""><i class="bi bi-facebook"></i></a>
                                            <a href=""><i class="bi bi-instagram"></i></a>
                                            <a href=""><i class="bi bi-linkedin"></i></a>
                                        </div>
                                    </div>
                                    <div class="member-info">
                                        <h4>William Anderson</h4>
                                        <span>Cardiology</span>
                                    </div>
                                </div>
                            </div><!-- End Team Member -->

                            <div class="col-lg-3 col-md-6 d-flex align-items-stretch" data-aos="fade-up"
                                data-aos-delay="400">
                                <div class="team-member">
                                    <div class="member-img">
                                        <img src="assets/img/doctors/doctors-4.jpg" class="img-fluid" alt="">
                                        <div class="social">
                                            <a href=""><i class="bi bi-twitter-x"></i></a>
                                            <a href=""><i class="bi bi-facebook"></i></a>
                                            <a href=""><i class="bi bi-instagram"></i></a>
                                            <a href=""><i class="bi bi-linkedin"></i></a>
                                        </div>
                                    </div>
                                    <div class="member-info">
                                        <h4>Amanda Jepson</h4>
                                        <span>Neurosurgeon</span>
                                    </div>
                                </div>
                            </div><!-- End Team Member -->

                        </div>

                    </div>

                </section><!-- /Doctors Section -->

                <!-- Gallery Section -->
                <section id="gallery" class="gallery section">

                    <!-- Section Title -->
                    <div class="container section-title" data-aos="fade-up">
                        <h2>Gallery</h2>
                        <p>Necessitatibus eius consequatur ex aliquid fuga eum quidem sint consectetur velit</p>
                    </div><!-- End Section Title -->

                    <div class="container" data-aos="fade-up" data-aos-delay="100">

                        <div class="swiper init-swiper">
                            <script type="application/json" class="swiper-config">
                    {
                    "loop": true,
                    "speed": 600,
                    "autoplay": {
                    "delay": 5000
                    },
                    "slidesPerView": "auto",
                    "centeredSlides": true,
                    "pagination": {
                    "el": ".swiper-pagination",
                    "type": "bullets",
                    "clickable": true
                    },
                    "breakpoints": {
                    "320": {
                    "slidesPerView": 1,
                    "spaceBetween": 0
                    },
                    "768": {
                    "slidesPerView": 3,
                    "spaceBetween": 20
                    },
                    "1200": {
                    "slidesPerView": 5,
                    "spaceBetween": 20
                    }
                    }
                    }
                </script>
                            <div class="swiper-wrapper align-items-center">
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-1.jpg"><img
                                            src="assets/img/gallery/gallery-1.jpg" class="img-fluid" alt=""></a></div>
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-2.jpg"><img
                                            src="assets/img/gallery/gallery-2.jpg" class="img-fluid" alt=""></a></div>
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-3.jpg"><img
                                            src="assets/img/gallery/gallery-3.jpg" class="img-fluid" alt=""></a></div>
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-4.jpg"><img
                                            src="assets/img/gallery/gallery-4.jpg" class="img-fluid" alt=""></a></div>
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-5.jpg"><img
                                            src="assets/img/gallery/gallery-5.jpg" class="img-fluid" alt=""></a></div>
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-6.jpg"><img
                                            src="assets/img/gallery/gallery-6.jpg" class="img-fluid" alt=""></a></div>
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-7.jpg"><img
                                            src="assets/img/gallery/gallery-7.jpg" class="img-fluid" alt=""></a></div>
                                <div class="swiper-slide"><a class="glightbox" data-gallery="images-gallery"
                                        href="assets/img/gallery/gallery-8.jpg"><img
                                            src="assets/img/gallery/gallery-8.jpg" class="img-fluid" alt=""></a></div>
                            </div>
                            <div class="swiper-pagination"></div>
                        </div>

                    </div>

                </section><!-- /Gallery Section -->


            </main>

            <%@include file="WEB-INF/includes/footer-register.jsp" %>

                <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i
                        class="bi bi-arrow-up-short"></i></a>

                <!-- Scroll Top -->
                <script src="<c:url value="/assets/vendor/php-email-form/validate.js" />"></script>
                <script src="<c:url value="/assets/vendor/aos/aos.js" />"></script>
                <script src="<c:url value="/assets/vendor/glightbox/js/glightbox.min.js" />"></script>
                <script src="<c:url value="/assets/vendor/purecounter/purecounter_vanilla.js" />"></script>
                <script src="<c:url value="/assets/vendor/swiper/swiper-bundle.min.js" />"></script>
                <script src="<c:url value="/assets/vendor/bootstrap/js/bootstrap.bundle.min.js" />"></script>
                <script src="<c:url value="/assets/js/main.js" />"></script>