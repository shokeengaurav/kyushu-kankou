<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="aiwa.entity.Item" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>観光スポット一覧 | 九州の秘景</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.1/dist/css/bootstrap.min.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/style.css">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/header.css">

</head>

<body>

<%@ include file="header.jsp" %>

<!-- PAGE HERO -->
<section class="list-hero">

    <div class="list-hero-content">

        <p class="list-hero-subtitle">
            DISCOVER THE BEAUTY OF KYUSHU
        </p>

        <h1>
            九州の絶景を<br>
            探しに行こう。
        </h1>

        <p class="list-hero-description">
            美しい山、滝、海、そして大自然。<br>
            あなたのお気に入りの場所を見つけましょう。
        </p>

        <a href="#spots" class="list-hero-btn">
            スポットを見る ↓
        </a>

    </div>

</section>



<!-- ITEM LIST -->
<section class="item-list-section" id="spots">

    <div class="container">

        <div class="row g-4">

            <%
                List<Item> items =
                    (List<Item>) request.getAttribute("items");

                if (items != null) {
                    for (Item item : items) {
            %>

            <!-- BOOTSTRAP 6 COLUMN -->
            <div class="col-12 md:col-6 lg:col-4">

                <div class="spot-card">

                    <a href="<%= request.getContextPath() %>/ItemDetailController?id=<%= item.getId() %>">
					    <img src="<%= item.getImage() %>"
					         class="spot-image"
					         alt="<%= item.getName() %>">
					</a>

                    <div class="spot-content">

                        <span class="spot-prefecture">
                            <%= item.getPrefecture() %>
                        </span>

                        <h4>
                            <%= item.getName() %>
                        </h4>

                        <p class="spot-english">
                            <%= item.getEngname() %>
                        </p>

                        <p class="spot-type">
                            <%= item.getType() %>
                        </p>

                        <a href="<%= request.getContextPath() %>/ItemDetailController?id=<%= item.getId() %>"
						   class="btn spot-btn">
						    詳しく見る →
						</a>

                    </div>
                </div>

            </div>

            <%
                    }
                }
            %>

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

</body>
</html>