
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="aiwa.entity.Item" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>人気ランキング | 九州の秘景</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.1/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/header.css">
</head>

<body>

<%@ include file="header.jsp" %>



<!-- RANKING HERO -->
<section style="
    background: linear-gradient(135deg, #e5f1e8, #f5f8f3);
    padding: 55px 20px;
    text-align: center;
    width: 100%;
    box-sizing: border-box;
">

    <div style="
        max-width: 900px;
        margin: 0 auto;
    ">

        <p style="
            color: #54836a;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 4px;
            margin-bottom: 14px;
        ">
            DISCOVER KYUSHU'S BEST
        </p>

        <h1 style="
            color: #075b43;
            font-size: 38px;
            font-weight: 700;
            letter-spacing: 2px;
            margin: 0;
        ">
            九州の人気スポット
        </h1>

        <div style="
            width: 55px;
            height: 3px;
            background: #83b995;
            margin: 20px auto;
            border-radius: 5px;
        "></div>

        <p style="
            color: #64776b;
            font-size: 15px;
            line-height: 1.9;
            margin: 0;
        ">
            みんなに選ばれた、九州の美しい絶景スポット。
            <br>
            次の旅先を見つけてみませんか？
        </p>

    </div>
</section>



<!-- RANKING LIST -->
<section class="item-list-section ranking-list-section">
    <div class="container">

        <div class="row g-4">

            <%
                List<Item> items =
                    (List<Item>) request.getAttribute("items");

                if (items != null && !items.isEmpty()) {

                    int rank = 1;

                    for (Item item : items) {
            %>

            <div class="col-12 md:col-6 lg:col-4">

                <div class="spot-card">

				    <div class="ranking-image-wrap">
				
				        <a href="<%= request.getContextPath() %>/ItemDetailController?id=<%= item.getId() %>">
				            <img src="<%= item.getImage() %>"
				                 class="spot-image"
				                 alt="<%= item.getName() %>">
				        </a>
				
				        <div class="ranking-image-wrapper">

						    <div class="ranking-number">
						        #<%= rank %>
						    </div>
						
						</div>
										
				    </div>

                    <div class="spot-content">

                        <span class="spot-prefecture">
                            <%= item.getPrefecture() %>
                        </span>

                        <h4><%= item.getName() %></h4>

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
                        rank++;
                    }

                } else {
            %>

                <div class="col-12 text-center">
                    <p>ランキングデータがありません。</p>
                </div>

            <%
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
