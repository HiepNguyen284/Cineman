<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Bán Vé Tại Quầy</title>
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/ticket-selling.css"
    />
  </head>
  <body>
    <div class="container">
      <div class="page-title">Bán Vé Tại Quầy</div>

      <div class="steps">
        <div class="step active">
          <div class="step-number">1</div>
          <div class="step-title">Chọn Phim</div>
          <div class="step-subtitle">Tìm và chọn phim</div>
        </div>
        <div class="step">
          <div class="step-number">2</div>
          <div class="step-title">Chọn Suất</div>
          <div class="step-subtitle">Lịch chiếu</div>
        </div>
        <div class="step">
          <div class="step-number">3</div>
          <div class="step-title">Chọn Chỗ</div>
          <div class="step-subtitle">Ghế ngồi</div>
        </div>
        <div class="step">
          <div class="step-number">4</div>
          <div class="step-title">Thanh Toán</div>
          <div class="step-subtitle">Hoàn tất</div>
        </div>
      </div>

      <div class="main-content">
        <div class="content-area">
          <div class="search-section">
            <div class="search-title">Tìm Kiếm Phim</div>
            <form method="get" action="${pageContext.request.contextPath}/MovieServlet" class="search-form">
              <input type="hidden" name="action" value="search" />
              <input type="text" name="movieTitle" class="search-input" placeholder="Nhập tên phim..." value="${searchKeyword}" />
              <button type="submit" class="search-btn">Tìm Kiếm</button>
            </form>
          </div>

          <div class="movies-section">
            <div class="movies-title">Danh Sách Phim</div>

            <c:choose>
              <c:when test="${movies != null && !movies.isEmpty()}">
                <div class="movies-grid">
                  <c:forEach var="movie" items="${movies}">
                    <div class="movie-card" data-id="${movie.id}" data-title="${movie.title}" data-genre="${movie.genre}" data-duration="${movie.duration}" onclick="selectMovie(this)">
                      <div class="movie-title">${movie.title}</div>
                      <div class="movie-meta">
                        <span>${movie.genre}</span>
                      </div>
                      <div class="movie-rating">
                        <span>${movie.duration} phút</span>
                      </div>
                    </div>
                  </c:forEach>
                </div>
              </c:when>
              <c:otherwise>
                <div class="no-movies">
                  <h3>Không có phim nào</h3>
                  <p>
                    <c:choose>
                      <c:when test="${searchKeyword != null}">
                        Không tìm thấy phim nào với từ khóa "${searchKeyword}".
                      </c:when>
                      <c:otherwise>
                        Hiện tại không có phim nào đang chiếu.
                      </c:otherwise>
                    </c:choose>
                  </p>
                </div>
              </c:otherwise>
            </c:choose>
          </div>
        </div>

        <div class="sidebar">
          <form class="info-card" action="${pageContext.request.contextPath}/ScheduleScreeningServlet" method="get">
            <div class="info-title">Thông Tin Đặt Vé</div>

            <div class="member-input">
              <input type="text" name="memberCode" placeholder="Mã thẻ thành viên (tùy chọn)" />
            </div>
            <input type="hidden" name="action" value="list" />
            <input type="hidden" id="movieId" name="movieId" />
            <input type="hidden" id="movieTitle" name="movieTitle" />
            <input type="hidden" id="movieGenre" name="movieGenre" />
            <input type="hidden" id="movieDuration" name="movieDuration" />

            <div class="selection-summary">
              <div class="summary-item">
                <span>Phim đã chọn:</span>
                <span id="selectedMovieText">Chưa chọn</span>
              </div>
            </div>

            <button type="submit" class="next-btn" id="nextBtn" disabled>
              Tiếp Theo →
            </button>
          </form>
        </div>
      </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/js/ticket-selling.js"></script>
  </body>
</html>
