<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>九州の秘景 | 自然に出会う旅</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.1/dist/css/bootstrap.min.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.2/font/bootstrap-icons.min.css">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/style.css">
    
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/header.css">
    
</head>

<body>

<!-- HEADER -->
<%@ include file="header.jsp" %>


<!-- HERO SECTION -->
<section class="hero">

    <div class="container">

        <div class="row align-items-center">

            <div class="col-12 col-lg-8">

                <p class="hero-subtitle">
                    DISCOVER THE BEAUTY OF KYUSHU
                </p>

                <h1>
                    九州の自然と<br>
                    出会う旅へ。
                </h1>

                <p class="hero-description">
                    まだ知らない九州の絶景を探しに行こう。<br>
                    美しい山、滝、海、そして大自然が待っています。
                </p>

                <a href="ItemListController" class="btn explore-btn">
                    スポットを探す
                    <i class="bi bi-arrow-right"></i>
                </a>

            </div>

            <div class="col-lg-5 text-center">

                <img src="${pageContext.request.contextPath}/images/logo.png"
                    class="hero-logo img-fluid"
                    alt="九州の秘景">

            </div>

        </div>

    </div>

</section>



<!-- CATEGORY SECTION -->
<section class="category-section">
    <div class="container">
        <div class="row g-4">

            <div class="section-title">
                <p>EXPLORE KYUSHU</p>
                <h2>九州を探す</h2>
                <span>あなたのお気に入りの場所を見つけよう。</span>
            </div>

            <!-- 1. Mountains, Highlands, Volcanoes and Grasslands -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=山・高原・火山・草原" class="category-card">
                    <i class="bi bi-triangle"></i>
                    <h5>山・高原・火山・草原</h5>
                    <span>Mountains & Highlands</span>
                </a>
            </div>

            <!-- 2. Waterfalls, Valleys, Caves and Springs -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=滝・渓谷・洞窟・湧水" class="category-card">
                    <i class="bi bi-water"></i>
                    <h5>滝・渓谷・洞窟・湧水</h5>
                    <span>Waterfalls & Caves</span>
                </a>
            </div>

            <!-- 3. Sea, Islands, Lakes and Coastlines -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=海・島・湖・海岸" class="category-card">
                    <i class="bi bi-tsunami"></i>
                    <h5>海・島・湖・海岸</h5>
                    <span>Sea & Islands</span>
                </a>
            </div>

            <!-- 4. Hot Springs and Relaxation -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=温泉・癒やし" class="category-card">
                    <i class="bi bi-droplet"></i>
                    <h5>温泉・癒やし</h5>
                    <span>Hot Springs & Relaxation</span>
                </a>
            </div>

            <!-- 5. Parks, Gardens, Flowers and Forests -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=公園・庭園・花・森林" class="category-card">
                    <i class="bi bi-flower1"></i>
                    <h5>公園・庭園・花・森林</h5>
                    <span>Parks & Gardens</span>
                </a>
            </div>

            <!-- 6. Observation Decks and Scenic Spots -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=展望台・絶景スポット" class="category-card">
                    <i class="bi bi-binoculars"></i>
                    <h5>展望台・絶景スポット</h5>
                    <span>Scenic Viewpoints</span>
                </a>
            </div>

            <!-- 7. Shrines and Temples -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=神社・寺院" class="category-card">
                    <i class="bi bi-house"></i>
                    <h5>神社・寺院</h5>
                    <span>Shrines & Temples</span>
                </a>
            </div>

            <!-- 8. Castles, Historic Sites and Historic Streets -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=城・史跡・歴史的街並み" class="category-card">
                    <i class="bi bi-bank"></i>
                    <h5>城・史跡・歴史的街並み</h5>
                    <span>Castles & Historic Sites</span>
                </a>
            </div>

            <!-- 9. Museums and Archives -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=博物館・資料館" class="category-card">
                    <i class="bi bi-building"></i>
                    <h5>博物館・資料館</h5>
                    <span>Museums & Archives</span>
                </a>
            </div>

            <!-- 10. Art Museums and Art -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=美術館・アート" class="category-card">
                    <i class="bi bi-palette"></i>
                    <h5>美術館・アート</h5>
                    <span>Art & Galleries</span>
                </a>
            </div>

            <!-- 11. Zoos and Aquariums -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=動物園・水族館" class="category-card">
                    <i class="bi bi-water"></i>
                    <h5>動物園・水族館</h5>
                    <span>Zoos & Aquariums</span>
                </a>
            </div>

            <!-- 12. Theme Parks and Leisure -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=テーマパーク・レジャー" class="category-card">
                    <i class="bi bi-stars"></i>
                    <h5>テーマパーク・レジャー</h5>
                    <span>Theme Parks & Leisure</span>
                </a>
            </div>

            <!-- 13. Bridges, Roads and Transportation -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=橋・道路・交通" class="category-card">
                    <i class="bi bi-signpost"></i>
                    <h5>橋・道路・交通</h5>
                    <span>Bridges & Transportation</span>
                </a>
            </div>

            <!-- 14. Towns, Markets and Shopping Facilities -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=街・市場・商業施設" class="category-card">
                    <i class="bi bi-shop"></i>
                    <h5>街・市場・商業施設</h5>
                    <span>Towns & Shopping</span>
                </a>
            </div>

            <!-- 15. Culture, Experiences and Tourist Facilities -->
            <div class="col-4 col-md-2">
                <a href="ItemListController?type=文化・体験・観光施設" class="category-card">
                    <i class="bi bi-camera"></i>
                    <h5>文化・体験・観光施設</h5>
                    <span>Culture & Experiences</span>
                </a>
            </div>

        </div>
    </div>
</section>



<!-- RECOMMENDED SECTION -->
<section class="recommended-section">

    <div class="container">

        <div class="section-title">

            <p>RECOMMENDED SPOTS</p>

            <h2>おすすめスポット</h2>

            <span>九州で出会える、美しい自然の景色。</span>

        </div>

        <div class="text-center mt-4">

            <a href="ItemListController" class="btn all-spots-btn">
                すべてのスポットを見る
                <i class="bi bi-arrow-right"></i>
            </a>

        </div>

    </div>

</section>


<!-- FOOTER -->
<footer>

    <div class="container text-center">

        <h4>九州の秘景</h4>

        <p>自然に出会う旅</p>

        <hr>

        <small>© 2026 九州の秘景 All Rights Reserved.</small>

    </div>

</footer>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>