<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <title>首页</title>
    <!-- Main Stylesheet -->
    <link rel="stylesheet" href="/home/home_index/css/style.css">
    <link rel="stylesheet" href="/home/home_index/css/responsive.css">
</head>

<body>
<!-- Preloader Start -->
<div class="preloader"></div>
<!-- Preloader End -->
<!-- header Start -->
<header class="header-style-two">
    <div class="header-wrapper">
        <div class="header-top-area bg-primary-color d-none d-lg-block">
            <div class="container">
                <div class="row">
                    <div class="col-lg-6 header-top-left-part">
                        <div class="language">
                            <a class="" href="/system/login"></i> 前往后台</a>
                        </div>
                    </div>
                    <div class="col-lg-6 header-top-right-part text-right">

                        <div class="language">
                            <a class="" href="/home/index/login"></i> 登录</a>
                        </div>
                    </div>

                </div>
            </div>
        </div>
        <div class="header-navigation-area two-layers-header">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
                        <a class="navbar-brand logo f-left mrt-10 mrt-md-0" target="_blank" href="https://www.yuanlrc.com/">
                            <img id="logo-image" class="img-center" src="/home/images/efc15d966b67788deb395b007244a41.jpg" alt="">
                        </a>
                        <div class="mobile-menu-right"></div>

                        <div class="side-panel-content">
                            <div class="close-icon">
                                <button><i class="webex-icon-cross"></i></button>
                            </div>
                            <div class="side-panel-logo mrb-30">

                            </div>
                            <div class="side-info mrb-30">


                            </div>

                        </div>

                    </div>
                                   <#if ylrc_auth??>
                                       <#if ylrc_auth!= 1>
    <div class="top-nav" id="show-copyright">
        <div class="container fn-clear" align="center">
            <p style="color:red;font-size:16px;">
                本系统由<a href="https://www.yuanlrc.com/product/details.html?pid=413">【猿来入此】</a>发布，请认准官网获取，官网获取的正版源码提供免费更新升级！
                <a href="javascript:alert('请登录后台首页填写订单号进行验证，验证通过后刷新此页面，版权信息会自动消失！')" id="order-auth-btn">点此去版权</a>
                <a href="https://www.yuanlrc.com/">点此进入官网</a>
            </p>
        </div>
    </div>
                                       </#if>
                                   </#if>
                </div>
            </div>
        </div>
    </div>
</header>
<!-- header End -->
<!-- Home Slider Start -->
<section class="banner-section">
    <div class="home-carousel owl-theme owl-carousel">
        <div class="slide-item">
            <div class="image-layer" data-background="/home/home_index/images/bg/1.jpg"></div>
            <div class="auto-container">
                <div class="row clearfix">
                    <div class="col-xl-12 col-lg-12 col-md-12 content-column">
                        <div class="content-box">
                            <h1>请享用! XX快递 <br> 快递服务</h1>
                            <p><br></p>
                            <div class="btn-box">

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="slide-item">
            <div class="image-layer" data-background="/home/home_index/images/bg/2.jpg"></div>
            <div class="auto-container">
                <div class="row clearfix">
                    <div class="col-xl-12 col-lg-12 col-md-12 content-column text-center">
                        <div class="content-box">
                            <h1>请享用! XX快递 <br> 快递服务</h1>
                            <p><br></p>
                            <div class="btn-box">

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="slide-item">
            <div class="image-layer" data-background="/home/home_index/images/bg/3.jpg"></div>
            <div class="auto-container">
                <div class="row clearfix">
                    <div class="col-xl-12 col-lg-12 col-md-12 content-column">
                        <div class="content-box">
                            <h1>请享用! XX快递 <br> 快递服务</h1>
                            <p><br></p>
                            <div class="btn-box">

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- Home Slider End -->
<!-- About Title Section Start -->
<section class="about-section bg-silver-light pdt-110 pdb-100">
    <div class="container">
        <div class="row">
            <div class="col-md-12 col-xl-6">
                <div class="about-us-wrapper">
                    <h6 class="text-primary-color side-line-left mrb-15">优秀的服务</h6>
                    <h2>最快速，最安全，可信赖的快递服务</h2>
                </div>
            </div>
            <div class="col-md-12 col-xl-6">
                <p class="content-border-left mrt-30">

                </p>
            </div>
        </div>
    </div>
</section>
<!-- About Title Section End -->
<!-- About Section Start -->
<section class="about-section anim-object pdt-0 pdb-170 pdb-lg-110" data-background="/home/home_index/images/bg/abs-bg1.png">
    <div class="container">
        <div class="row mrb-80 align-items-center">
            <div class="col-md-12 col-xl-6">
                <div class="row mrt-110">
                    <div class="col-md-6 col-xl-6">
                        <div class="about-feature-box">
                            <div class="about-feature-box-icon">
                                <span class="webexflaticon flaticon-delivery-truck-1"></span>
                            </div>
                            <div class="about-feature-box-content">
                                <div class="title">
                                    <h3>准时交货</h3>
                                </div>

                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 col-xl-6">
                        <div class="about-feature-box">
                            <div class="about-feature-box-icon">
                                <span class="webexflaticon flaticon-globe"></span>
                            </div>
                            <div class="about-feature-box-content">
                                <div class="title">
                                    <h3>全国服务</h3>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-6 col-lg-12">
                <div class="about-image-block mrt--110 mrt-lg-0 mrr-30 mrr-lg-0">
                    <img class="img-full js-tilt" src="/home/home_index/images/about/ab1.jpg" alt="">
                </div>
            </div>
        </div>
        <div class="row align-items-center">
            <div class="col-md-12 col-xl-6">
                <div class="about-image-box mrr-60 mrr-lg-0 mrb-lg-110">
                    <img class="about-image1 img-full js-tilt d-none d-xl-block" src="/home/home_index/images/about/ab2.jpg" alt="">
                    <img class="about-image2 img-full" src="/home/home_index/images/about/ab3.jpg" alt="">
                    <div class="experience">
                        <h4>1+</h4>
                        <p>我们有多年经验</p>
                    </div>
                </div>
            </div>
            <div class="col-md-12 col-xl-6 pdl-60">
                <h5 class="side-line-left text-primary-color mrb-15">关于我们</h5>
                <h2 class="text-uppercase mrb-30">提供值得信赖的快递服务</h2>

            </div>
        </div>
    </div>
</section>
<!-- About Section End -->
<!-- Service Titile Area Start -->
<section class="bg-primary-color pdt-110 pdb-150">
    <div class="section-title mrb-0">
        <div class="container">
            <div class="row">
                <div class="col-lg-5">
                    <div class="section-title-left-part text-xl-right text-left mrb-20 mrb-sm-30">
                        <div class="section-left-sub-title mb-20">
                            <h5 class="sub-title text-white">我们所有服务</h5>
                        </div>
                        <h2 class="title text-white">我们提供的服务</h2>
                    </div>
                </div>
                <div class="col"></div>
                <div class="col-lg-6">
                    <div class="section-title-right-part">
                        <p class="text-white">我们为您提供最快速，最安全，可信赖的快递服务</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- Service Titile Area End -->
<!-- Service Content Area Start -->
<section class="service-content-area pdb-200">
    <div class="section-content">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xl-4 col-lg-6">
                    <div class="service-item-box mrt--110 mrb-md-0">
                        <div class="service-item-thumb">
                            <img class="img-full" src="/home/home_index/images/service/service1.jpg" alt="">
                            <div class="service-item-icon">
                                <i class="fas fa-plane-departure"></i>
                            </div>
                        </div>
                        <div class="service-item-content">
                            <div class="service-item-title">
                                <h3 class="mrb-15">空运</h3>
                            </div>

                        </div>
                    </div>
                </div>
                <div class="col-xl-4 col-lg-6">
                    <div class="service-item-box mrt--110 mrt-md-30 mrb-lg-60">
                        <div class="service-item-thumb">
                            <img class="img-full" src="/home/home_index/images/service/service2.jpg" alt="">
                            <div class="service-item-icon">
                                <i class="fas fa-ship"></i>
                            </div>
                        </div>
                        <div class="service-item-content">
                            <div class="service-item-title">
                                <h3 class="mrb-15">海运</h3>
                            </div>

                        </div>
                    </div>
                </div>
                <div class="col-xl-4 col-lg-6">
                    <div class="service-item-box mrt--110 mrt-lg-30 mrb-lg-60">
                        <div class="service-item-thumb">
                            <img class="img-full" src="/home/home_index/images/service/service3.jpg" alt="">
                            <div class="service-item-icon">
                                <i class="fas fa-shipping-fast"></i>
                            </div>
                        </div>
                        <div class="service-item-content">
                            <div class="service-item-title">
                                <h3 class="mrb-15">公路货运</h3>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
            <div class="row mrt-60">
                <div class="col-xl-12 text-center">
                    <h5><span></span></h5>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- Service Content Area End -->
<!-- Divider Section Start -->
<section class="person-object pdt-110 pdb-80" data-background="/home/home_index/images/bg/1.jpg" data-overlay-dark="1">
    <div class="section-content">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 col-xl-5 mrb-sm-110 mrb-lg-30">

                </div>
                <div class="col-lg-12 col-xl-7">
                    <div class="row">
                        <div class="col-md-6 col-lg-6 col-xl-6">
                            <div class="funfact js-tilt mrb-30" style="position: relative;left: 290px;top: -100px;">
                                <div class="icon">
                                    <span class="webexflaticon flaticon-delivery-truck-1"></span>
                                </div>
                                <h2 class="counter">${packages}</h2>
                                <h5 class="title">签收包裹</h5>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col"></div>
            </div>
        </div>
    </div>
</section>

<section class="pdb-90">

</section>
<!-- Clients Section End -->
<!-- Project Section Start -->
<section class="bg-secondary-color pdt-110 pdb-5" data-background="/home/home_index/images/bg/abs-bg3.png">
    <div class="section-title mrb-60">
        <div class="container">
            <div class="row">

            </div>
        </div>
    </div>
    <div class="section-content">
        <div class="container-fluid">
            <div class="row">
                <div class="owl-carousel project-items-4col project-nav">
                    <div class="project-item">
                        <div class="project-thumb">
                            <img class="img-full" src="/home/home_index/images/project/project_01.jpg" alt="">

                            <div class="project-details p-4">
                                <h6 class="project-category side-line mrb-5">货物运输</h6>
                                <h3 class="project-title">港口运输</h3>
                            </div>
                        </div>
                    </div>
                    <div class="project-item">
                        <div class="project-thumb">
                            <img class="img-full" src="/home/home_index/images/project/project_06.jpg" alt="">

                            <div class="project-details p-4">
                                <h6 class="project-category side-line mrb-5">货物运输</h6>
                                <h3 class="project-title">航空运输</h3>
                            </div>
                        </div>
                    </div>
                    <div class="project-item">
                        <div class="project-thumb">
                            <img class="img-full" src="/home/home_index/images/project/project_05.jpg" alt="">

                            <div class="project-details p-4">
                                <h6 class="project-category side-line mrb-5">货物运输</h6>
                                <h3 class="project-title">公路运输</h3>
                            </div>
                        </div>
                    </div>
                    <div class="project-item">
                        <div class="project-thumb">
                            <img class="img-full" src="/home/home_index/images/project/project_04.jpg" alt="">

                            <div class="project-details p-4">
                                <h6 class="project-category side-line mrb-5">货物运输</h6>
                                <h3 class="project-title">远洋运输</h3>
                            </div>
                        </div>
                    </div>

                    <div class="project-item">
                        <div class="project-thumb">
                            <img class="img-full" src="/home/home_index/images/project/ABUIABACGAAgt4e39gUo3_CW3gYwgA84oAY.jpg"
                                 style="height: 513.5px" alt="">

                            <div class="project-details p-4">
                                <h6 class="project-category side-line mrb-5">仓储仓配</h6>
                                <h3 class="project-title">仓储物流</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="pdt-90 bg-pos-center-center" data-background="/home/home_index/images/bg/3.jpg" data-overlay-dark="6">
    <div class="section-content">
        <div class="container-fluid">
            <div class="row justify-content-start">
                <div class="col-md-12 col-lg-6 col-xl-6">
                    <div class="about-image-block-3">
                        <img class="left-infinite-img img-full" src="/home/home_index/images/about/person2.png" alt="">
                    </div>
                </div>
                <div class="col-md-12 col-lg-6 col-xl-4 p-md-5 pd-sm-25">
                    <h5 class="mrb-15 text-white side-line-left">为什么选择我们?</h5>
                    <h2 class="text-white mrb-30">我们非常快速安全运送您的包裹</h2>


                </div>
            </div>
        </div>
    </div>
</section>

<footer class="footer anim-object2">
    <div class="footer-main-area" data-background="/home/home_index/images/footer-bg.png">
        <div class="container">
            <div class="row">
                <div class="col-xl-4 col-lg-6 col-md-6">
                    <div class="widget footer-widget">

                    </div>
                </div>


            </div>
        </div>
    </div>
    <div class="footer-bottom-area">
        <div class="container footer-border-top pdt-30 pdb-10">
            <div class="row">
                <div class="col-xl-12">

                </div>
            </div>
        </div>
    </div>
</footer>
<!-- Footer Area End -->
<!-- BACK TO TOP SECTION -->
<div class="back-to-top bg-primary-color">
    <i class="fab fa-angle-up"></i>
</div>
<!-- Integrated important scripts here -->
<script src="/home/home_index/js/jquery.v1.12.4.min.js"></script>
<script src="/home/home_index/js/bootstrap.min.js"></script>
<script src="/home/home_index/js/jquery-core-plugins.js"></script>
<script src="/home/home_index/js/main.js"></script>
</body>

</html>
