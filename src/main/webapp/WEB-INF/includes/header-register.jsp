
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>

<header id="header" class="header sticky-top">

    <div class="branding d-flex align-items-center">

        <div class="container position-relative d-flex align-items-center justify-content-end">
            <a href="<c:url value="/index.jsp" />" class="logo d-flex align-items-center me-auto">
                <img src="assets/img/logo.png"  alt="">
            </a>

            <nav id="navmenu" class="navmenu">
                <ul>
                    <li><a href="index.jsp" class="active">Home</a></li>
            </nav>
        </div>
    </div>
</header>