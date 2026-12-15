
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String currentPage = request.getRequestURI();

    boolean homeActive =
        currentPage.endsWith("/home.jsp");

    boolean listActive =
        currentPage.endsWith("/itemListView.jsp") ||
        currentPage.endsWith("/itemDetailView.jsp");

    boolean rankingActive =
        currentPage.endsWith("/ranking.jsp");
%>

<nav class="navbar navbar-expand-lg navbar-dark site-navbar">
    <div class="container">

        <!-- LOGO -->
        <a class="navbar-brand"
           href="${pageContext.request.contextPath}/HomeController">

            <img src="${pageContext.request.contextPath}/images/logo.png"
                 alt="九州の秘景"
                 class="navbar-logo">
        </a>

        <!-- NAVIGATION -->
<div class="navbar-nav ms-auto align-items-center">

    <!-- SEARCH BAR -->
    <form action="${pageContext.request.contextPath}/SearchController"
          method="get"
          class="header-search">

        <input type="text"
               name="keyword"
               placeholder="スポットを検索..."
               required>

        <button type="submit">
            <i class="bi bi-search"></i>
        </button>

    </form>

    <a class="nav-link <%= homeActive ? "active" : "" %>"
       href="${pageContext.request.contextPath}/HomeController">
        ホーム
    </a>

    <a class="nav-link <%= listActive ? "active" : "" %>"
       href="${pageContext.request.contextPath}/ItemListController">
        観光スポット
    </a>

    <a class="nav-link <%= rankingActive ? "active" : "" %>"
       href="${pageContext.request.contextPath}/RankingController">
        ランキング
    </a>

</div>

    </div>
</nav>
