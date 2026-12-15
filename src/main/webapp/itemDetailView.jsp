
<%@ page import="aiwa.util.StringUtil" %>
<%@ page import="aiwa.entity.Item" %>
<%@ page import="aiwa.entity.Review" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>観光スポット詳細 | 九州の秘景</title>

<%
Item item = (Item) request.getAttribute("items");
%>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.2/font/bootstrap-icons.min.css">

<link rel="stylesheet"
    href="<%= request.getContextPath() %>/itemDetail.css">

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/header.css">
    
</head>


<body>

<%@ include file="header.jsp" %>

<% if (item != null) { %>




<!-- HERO SECTION -->
<section class="detail-hero">

    <div class="detail-hero-content">

        <p class="hero-subtitle">
            DISCOVER THE BEAUTY OF KYUSHU
        </p>

        <h1><%= item.getName() %></h1>

        <h3><%= item.getEngname() %></h3>

        <p class="hero-location">
            <i class="bi bi-geo-alt-fill"></i>
            <%= item.getPrefecture() %>
        </p>

        <a href="#destination-info" class="hero-btn">
            詳細を見る ↓
        </a>

    </div>

</section>


<!-- DESTINATION INFORMATION -->
<section class="destination-section" id="destination-info">

    <div class="container">

        <div class="detail-section-heading">
            <span>DESTINATION INFORMATION</span>
            <h2>スポット情報</h2>
            <p>この場所の魅力をもっと知ろう。</p>
        </div>

        <!-- MAIN DESTINATION CARD -->
        <div class="destination-detail-card">

            <div class="destination-photo">
                <img src="<%= item.getImage() %>"
                    alt="<%= item.getName() %>">
            </div>

            <div class="destination-description">

                <span class="category-label">
                    <%= item.getType() %>
                </span>

                <h3><%= item.getName() %></h3>

                <p class="english-name">
                    <%= item.getEngname() %>
                </p>

                <div class="destination-rating">
                    <%= StringUtil.toStar(item.getPopularity()) %>
                </div>

                <hr>

                <div class="basic-info">

                    <div>
                        <i class="bi bi-geo-alt-fill"></i>
                        <span><%= item.getPrefecture() %></span>
                    </div>

                    <div>
                        <i class="bi bi-ticket-perforated-fill"></i>
                        <span>
                            <%= StringUtil.toMoney(item.getTicket()) %> 円
                        </span>
                    </div>

                    <div>
                        <i class="bi bi-calendar-heart-fill"></i>
                        <span><%= item.getBesttimetovisit() %>月</span>
                    </div>

                </div>

            </div>

        </div>


        <!-- VISITOR INFORMATION -->
        <div class="detail-section-heading visitor-heading">
            <span>PLAN YOUR TRIP</span>
            <h2>旅行ガイド</h2>
            <p>訪れる前に確認しておきたい情報。</p>
        </div>


        <div class="row g-4 visitor-grid">

            <div class="col-md-6 col-lg-3">
                <div class="visitor-card">
                    <i class="bi bi-clock"></i>
                    <h5>営業時間</h5>
                    <p><%= item.getOpeninghours() %></p>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
                <div class="visitor-card">
                    <i class="bi bi-car-front"></i>
                    <h5>駐車場</h5>
                    <p><%= item.getParking() %></p>
                </div>
            </div>

            <div class="col-md-6 col-lg-3">
			    <div class="visitor-card">
			        <i class="bi bi-train-front"></i>			        <a href="<%= item.getAccess() %>"
			           target="_blank"
			           rel="noopener noreferrer">
			           <h5>アクセス</h5>
			        </a>
			    </div>
			</div>

            <div class="col-md-6 col-lg-3">
                <div class="visitor-card">
                    <i class="bi bi-geo-alt"></i>
                    <h5>住所</h5>
                    <p><%= item.getAddress() %></p>
                </div>
            </div>

        </div>


        <!-- ABOUT DESTINATION -->
        <section class="about-section">

            <div class="detail-section-heading">
                <span>DISCOVER MORE</span>
                <h2>この場所について</h2>
            </div>

            <div class="about-card">
                <%= StringUtil.toBr(item.getDetail()) %>
            </div>

        </section>


        <!-- VIDEO -->
        <section class="video-section">

            <div class="detail-section-heading">
                <span>WATCH AND EXPLORE</span>
                <h2>動画で見る</h2>
            </div>

            <div class="video-card">
                <%
				String videoUrl = item.getVideo();
				String embedUrl = "";
				
				if (videoUrl != null && !videoUrl.trim().isEmpty()) {
				
				    if (videoUrl.contains("watch?v=")) {
				
				        String videoId = videoUrl.substring(
				            videoUrl.indexOf("watch?v=") + 8
				        );
				
				        if (videoId.contains("&")) {
				            videoId = videoId.substring(
				                0, videoId.indexOf("&")
				            );
				        }
				
				        embedUrl = "https://www.youtube.com/embed/" + videoId;
				    }
				    else if (videoUrl.contains("youtu.be/")) {
				
				        String videoId = videoUrl.substring(
				            videoUrl.lastIndexOf("/") + 1
				        );
				
				        embedUrl = "https://www.youtube.com/embed/" + videoId;
				    }
				}
				%>
				
				<div class="video-container">
				
				    <% if (!embedUrl.isEmpty()) { %>
				
				        <iframe
				            src="<%= embedUrl %>"
				            title="Destination Video"
				            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
				            allowfullscreen>
				        </iframe>
				
				    <% } else { %>
				
				        <p>動画はありません。</p>
				
				    <% } %>
				
				</div>
            </div>

        </section>


<!-- REVIEW SECTION -->
<section class="review-section" id="reviews">

    <div class="detail-section-heading">
        <span>VISITOR REVIEWS</span>
        <h2>口コミ・レビュー</h2>
        <p>実際に訪れた人の感想をチェックしよう。</p>
    </div>

    <%
        List<Review> reviews =
            (List<Review>) request.getAttribute("reviews");

        Double averageRating =
            (Double) request.getAttribute("averageRating");

        Integer reviewCount =
            (Integer) request.getAttribute("reviewCount");

        if (averageRating == null) averageRating = 0.0;
        if (reviewCount == null) reviewCount = 0;
    %>

    <div class="review-summary">
        <h3><%= String.format("%.1f", averageRating) %> / 5</h3>
        <div class="review-stars">
            <%= StringUtil.toStar(averageRating) %>
        </div>
        <p><%= reviewCount %> 件のレビュー</p>
    </div>

    <!-- REVIEW FORM -->
    <div class="review-form-card">

        <h3>レビューを投稿する</h3>

        <form action="<%= request.getContextPath() %>/ReviewController"
              method="post">

            <input type="hidden" name="itemId"
                   value="<%= item.getId() %>">

            <div class="mb-3">
                <label class="form-label">お名前</label>
                <input type="text"
                       name="visitorName"
                       class="form-control"
                       maxlength="100"
                       placeholder="お名前を入力してください"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">評価</label>
                <select name="rating" class="form-select" required>
                    <option value="">星を選択してください</option>
                    <option value="5">★★★★★ - とても良い</option>
                    <option value="4">★★★★ - 良い</option>
                    <option value="3">★★★ - 普通</option>
                    <option value="2">★★ - あまり良くない</option>
                    <option value="1">★ - 良くない</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">コメント</label>
                <textarea name="comment"
                          class="form-control"
                          rows="4"
                          maxlength="2000"
                          placeholder="訪れた感想を書いてください"
                          required></textarea>
            </div>

            <button type="submit" class="review-submit-btn">
                レビューを投稿する
            </button>

        </form>
    </div>

    <!-- REVIEW LIST -->
    <div class="review-list">

        <h3>みんなのレビュー</h3>

        <% if (reviews != null && !reviews.isEmpty()) { %>

            <% for (Review review : reviews) { %>

                <div class="review-card">

                    <div class="review-card-header">
                        <strong>
                            <%= review.getVisitorName() %>
                        </strong>

                        <span class="review-date">
                            <%= review.getDateAndTime() %>
                        </span>
                    </div>

                    <div class="review-stars">
                        <% for (int i = 1; i <= 5; i++) { %>
                            <% if (i <= review.getRating()) { %>
                                <i class="bi bi-star-fill"></i>
                            <% } else { %>
                                <i class="bi bi-star"></i>
                            <% } %>
                        <% } %>
                    </div>

                    <p><%= review.getComment() %></p>

                </div>

            <% } %>

        <% } else { %>

            <p class="no-reviews">
                まだレビューはありません。最初のレビューを投稿してみましょう！
            </p>

        <% } %>

    </div>

</section>


        <!-- BACK BUTTON -->
        <div class="back-area">
            <a href="#" onclick="history.back(); return false;"
                class="back-button">
                <i class="bi bi-arrow-left"></i>
                一覧に戻る
            </a>
        </div>

    </div>

</section>


<!-- FOOTER -->
<footer class="detail-footer">

    <div class="container">

        <h4>九州の秘景</h4>
        <p>自然に出会う旅</p>

        <hr>

        <small>© 2026 九州の秘景 All Rights Reserved.</small>

    </div>

</footer>

<% } else { %>

<div class="container py-5">
    <h2>観光スポットが見つかりません。</h2>
    <a href="ItemListController">一覧に戻る</a>
</div>

<% } %>

</body>
</html>
