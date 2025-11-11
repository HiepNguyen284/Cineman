<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Chọn Suất Chiếu</title>
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/common.css"
    />
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/ticket-selling.css"
    />
  </head>
  <body>
    <div class="container">
      <div class="page-title">Chọn Suất Chiếu</div>

      <!-- Steps Progress -->
      <div class="steps">
        <div class="step completed active">
          <div class="step-number">1</div>
          <div class="step-title">Chọn Phim</div>
          <div class="step-subtitle">Hoàn thành</div>
        </div>
        <div class="step active">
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
          <div class="card">
            <div class="movie-info">
              <h2>${movie.title}</h2>
              <div class="movie-details">
                <p style="padding-top: 10px">Thể loại: ${movie.genre}</p>
                <p style="padding-top: 10px">Thời lượng: ${movie.duration} phút</p>
              </div>
            </div>
          </div>

          <div class="card">
            <div class="card-title">Chọn Suất Chiếu</div>

            <c:choose>
              <c:when test="${scheduleScreenings != null && !scheduleScreenings.isEmpty()}">
                <div class="schedules-grid">
                  <c:forEach var="schedule" items="${scheduleScreenings}">
                    <div
                      class="schedule-card"
                      data-id = "${schedule.id}"
                      data-screening_date = "${schedule.screeningDate}"
                      data-start_time = "${schedule.startTime}"
                      data-end_time = "${schedule.endTime}"
                      data-ticket_price = "${schedule.ticketPrice}"
                      data-available_seats = "${schedule.availableSeats}"
                      data-room_id = "${schedule.room.id}"
                      data-room_name = "${schedule.room.name}"
                      data-room_total_seats = "${schedule.room.totalSeats}"
                      onclick="selectScheduleScreening(this)"
                    >
                      <div class="showtime">${schedule.startTime}</div>
                      <div class="showdate">
                        <fmt:formatDate value="${schedule.screeningDate}" pattern="dd/MM/yyyy" />
                      </div>
                      <div class="price">
                        <fmt:formatNumber value="${schedule.ticketPrice}" type="currency" currencySymbol="₫" />
                      </div>
                    </div>
                  </c:forEach>
                </div>
              </c:when>
              <c:otherwise>
                <div class="no-schedules">
                  <h3>Không có suất chiếu</h3>
                  <p>Hiện tại không có suất chiếu nào cho phim này.</p>
                  <button class="btn btn-secondary" onclick="goBack()">
                    Quay lại
                  </button>
                </div>
              </c:otherwise>
            </c:choose>
          </div>
        </div>

        <div class="sidebar">
          <form class="info-card" action="${pageContext.request.contextPath}/SeatServlet" method="get">
            <div class="info-title">Thông Tin Đặt Vé</div>

            <div class="member-input">
              <input type="text" name="memberCode" placeholder="Mã thẻ thành viên (tùy chọn)" />
            </div>
            <input type="hidden" name="action" value="list" />
            <input type="hidden" id="scheduleId" name="scheduleId">
            <input type="hidden" id="screeningDate" name="screeningDate">
            <input type="hidden" id="startTime" name="startTime">
            <input type="hidden" id="endTime" name="endTime">
            <input type="hidden" id="availableSeats" name="availableSeats">
            <input type="hidden" id="ticketPrice" name="ticketPrice">

            <input type="hidden" id="movieId" name="movieId" value="${movie.id}" />
            <input type="hidden" id="movieTitle" name="movieTitle" value="${movie.title}" />
            <input type="hidden" id="movieGenre" name="movieGenre" value="${movie.genre}" />
            <input type="hidden" id="movieDuration" name="movieDuration" value="${movie.duration}" />

            <input type="hidden" id="roomId" name="roomId">
            <input type="hidden" id="roomName" name="roomName">
            <input type="hidden" id="roomTotalSeats" name="roomTotalSeats">

            <div class="selection-summary">
              <div class="summary-item">
                <p>Phim: ${movie.title}</p>
              </div>
              <div class="summary-item">
                <p>Thể loại: ${movie.genre}</p>
              </div>
              <div class="summary-item">
                <p>Thời gian: ${movie.duration} phút</p>
              </div>
              <div class="summary-item">
                <p id="selectedScheduleScreeningText">Lịch chiếu đã chọn: Chưa chọn</p>
              </div>
            </div>

            <button type="submit" class="next-btn" id="nextBtn" disabled>
              Tiếp Theo →
            </button>
          </form>
        </div>
      </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/js/showtime.js"></script>
  </body>
</html>
