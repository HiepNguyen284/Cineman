<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Chọn Ghế Ngồi</title>
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/common.css"
    />
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/ticket-selling.css"
    />
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/seat-selection-styles.css"
    />
  </head>
  <body>
    <div class="container">
      <div class="page-title">Chọn Ghế Ngồi</div>

      <div class="steps">
        <div class="step completed active">
          <div class="step-number">1</div>
          <div class="step-title">Chọn Phim</div>
          <div class="step-subtitle">Hoàn thành</div>
        </div>
        <div class="step completed active">
          <div class="step-number">2</div>
          <div class="step-title">Chọn Suất</div>
          <div class="step-subtitle">Hoàn thành</div>
        </div>
        <div class="step active">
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
            <div class="card-title">Sơ đồ ghế</div>

            <div class="seat-container">
              <div class="screen">MÀN HÌNH</div>

              <c:set var="prevRow" value="" />

              <c:forEach var="seat" items="${seats}" varStatus="i">
                <!-- Nếu bắt đầu hàng mới -->
                <c:if test="${seat.seatRow ne prevRow}">
                  <c:if test="${not i.first}">
                    </div> <!-- Kết thúc hàng trước -->
                  </c:if>
                  <div class="seat-row">
                    <span class="row-label">${seat.seatRow}</span>
                    <c:set var="prevRow" value="${seat.seatRow}" />
                </c:if>

                <!-- Một ghế -->
                <div class="
                      seat
                      ${seat.seatType eq 'VIP' ? 'vip' : (seat.seatType eq 'COUPLE' ? 'couple' : 'regular')}
                      ${seat.status eq 'SOLD' ? 'sold' : 'available'}
                    "
                    data-seat-id="${seat.id}"
                    data-seat-row="${seat.seatRow}"
                    data-seat-number="${seat.seatNumber}"
                    data-seat-type="${seat.seatType}"
                    data-seat-status="${seat.status}">
                  ${seat.seatRow}${seat.seatNumber}
                </div>

                <!-- Kết thúc dòng nếu là ghế cuối -->
                <c:if test="${i.last}">
                  </div>
                </c:if>
              </c:forEach>
            </div>

            <div class="legend">
              <div class="legend-item">
                <div class="legend-seat regular available"></div>
                <span>Ghế thường</span>
              </div>
              <div class="legend-item">
                <div class="legend-seat vip available"></div>
                <span>Ghế VIP</span>
              </div>
              <div class="legend-item">
                <div class="legend-seat couple available"></div>
                <span>Ghế đôi</span>
              </div>
              <div class="legend-item">
                <div class="legend-seat selected"></div>
                <span>Đã chọn</span>
              </div>
              <div class="legend-item">
                <div class="legend-seat sold"></div>
                <span>Đã bán</span>
              </div>
            </div>
          </div>
        </div>

        <div class="sidebar">
          <form class="info-card" action="${pageContext.request.contextPath}/PaymentServlet" method="get">
            <div class="info-title">Thông Tin Đặt Vé</div>

            <div class="member-input">
              <input type="text" name="memberCode" placeholder="Mã thẻ thành viên (tùy chọn)" />
            </div>
            <input type="hidden" name="action" value="displayPayment" />
            <input type="hidden" id="scheduleId" name="scheduleId" value="${schedule.id}">
            <input type="hidden" id="screeningDate" name="screeningDate" value="${schedule.screeningDate}">
            <input type="hidden" id="startTime" name="startTime" value="${schedule.startTime}">
            <input type="hidden" id="endTime" name="endTime" value="${schedule.endTime}">
            <input type="hidden" id="availableSeats" name="availableSeats" value="${schedule.availableSeats}">
            <input type="hidden" id="ticketPrice" name="ticketPrice" value="${schedule.ticketPrice}">

            <input type="hidden" id="movieId" name="movieId" value="${movie.id}" />
            <input type="hidden" id="movieTitle" name="movieTitle" value="${movie.title}" />
            <input type="hidden" id="movieGenre" name="movieGenre" value="${movie.genre}" />
            <input type="hidden" id="movieDuration" name="movieDuration" value="${movie.duration}" />

            <input type="hidden" id="roomId" name="roomId" value="${room.id}">
            <input type="hidden" id="roomName" name="roomName" value="${room.name}">
            <input type="hidden" id="roomTotalSeats" name="roomTotalSeats" value="${room.totalSeats}">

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
                <p>Phòng chiếu: ${room.name}</p>
              </div>
              <div class="summary-item">
                <p>Ngày chiếu: <fmt:formatDate value="${schedule.screeningDate}" pattern="dd/MM/yyyy"/></p>
              </div>
              <div class="summary-item">
                <p>Giờ chiếu: ${schedule.startTime}</p>
              </div>
              <div class="summary-item">
                <p>Giá vé: <fmt:formatNumber value="${schedule.ticketPrice}" type="number" groupingUsed="true"/></p>
              </div>
            </div>
            <div class="action-buttons">
              <button type="submit" class="next-btn" id="nextBtn" disabled>
                Xác nhận mua vé →
              </button>
            </div>
          </form>
        </div>
      </div>

    <script src="${pageContext.request.contextPath}/assets/js/seat-selection.js"></script>
  </body>
</html>
