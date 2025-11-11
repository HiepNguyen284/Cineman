<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <%@ taglib
uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Xác Nhận và Thanh Toán</title>
    
    <!-- Meta tags for JavaScript -->
    <meta name="contextPath" content="${pageContext.request.contextPath}" />
    <c:if test="${paymentSuccess}">
      <meta name="paymentSuccess" content="true" />
      <c:if test="${successInvoice != null}">
        <meta name="invoiceId" content="${successInvoice.id}" />
        <meta name="totalAmount" content="<fmt:formatNumber value="${successInvoice.totalAmount}" type="number" groupingUsed="true"/>" />
        <c:if test="${successTickets != null}">
          <meta name="ticketCount" content="${successTickets.size()}" />
        </c:if>
      </c:if>
    </c:if>
    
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
      href="${pageContext.request.contextPath}/assets/css/payment-styles.css"
    />
  </head>
  <body>
    <div class="container">
      <div class="page-title">Xác Nhận và Thanh Toán</div>

      <div class="steps">
        <div class="step completed">
          <div class="step-number">1</div>
          <div class="step-title">Chọn Phim</div>
          <div class="step-subtitle">Hoàn thành</div>
        </div>
        <div class="step completed">
          <div class="step-number">2</div>
          <div class="step-title">Chọn Suất</div>
          <div class="step-subtitle">Hoàn thành</div>
        </div>
        <div class="step completed">
          <div class="step-number">3</div>
          <div class="step-title">Chọn Chỗ</div>
          <div class="step-subtitle">Hoàn thành</div>
        </div>
        <div class="step active">
          <div class="step-number">4</div>
          <div class="step-title">Thanh Toán</div>
          <div class="step-subtitle">Xác nhận</div>
        </div>
      </div>

      <div class="main-content">
        <!-- Error message if any -->
        <c:if test="${not empty error}">
          <div class="error-message" style="background: #f8d7da; color: #721c24; padding: 15px; border-radius: 8px; margin-bottom: 20px; border: 1px solid #f5c6cb;">
            <strong>Lỗi:</strong> ${error}
          </div>
        </c:if>

        <div class="content-area">
          <!-- Thông tin đặt vé -->
          <div class="card">
            <div class="card-title">
              <i class="icon-ticket"></i>
              Thông Tin Đặt Vé
            </div>

            <div class="booking-info">
              <div class="info-row">
                <div class="info-group">
                  <label>Phim:</label>
                  <span class="movie-title">${movie.title}</span>
                </div>
                <div class="info-group">
                  <label>Thể loại:</label>
                  <span>${movie.genre}</span>
                </div>
              </div>

              <div class="info-row">
                <div class="info-group">
                  <label>Thời lượng:</label>
                  <span>${movie.duration} phút</span>
                </div>
                <div class="info-group">
                  <label>Phòng chiếu:</label>
                  <span>${room.name}</span>
                </div>
              </div>

              <div class="info-row">
                <div class="info-group">
                  <label>Ngày chiếu:</label>
                  <span
                    ><fmt:formatDate
                      value="${schedule.screeningDate}"
                      pattern="dd/MM/yyyy"
                  /></span>
                </div>
                <div class="info-group">
                  <label>Giờ chiếu:</label>
                  <span>${schedule.startTime} - ${schedule.endTime}</span>
                </div>
              </div>
            </div>
          </div>

          <!-- Chi tiết ghế và giá -->
          <div class="card">
            <div class="card-title">
              <i class="icon-seat"></i>
              Chi Tiết Ghế và Giá
            </div>

            <div class="seat-details" id="seatDetails">
              <c:forEach var="seat" items="${selectedSeats}">
                <div class="seat-item">
                  <div class="seat-info">
                    <span class="seat-type-badge 
                      <c:choose>
                        <c:when test="${seat.seatType == 'VIP'}">vip</c:when>
                        <c:when test="${seat.seatType == 'COUPLE'}">couple</c:when>
                        <c:otherwise>regular</c:otherwise>
                      </c:choose>">
                      <c:choose>
                        <c:when test="${seat.seatType == 'VIP'}">VIP</c:when>
                        <c:when test="${seat.seatType == 'COUPLE'}">Đôi</c:when>
                        <c:otherwise>Thường</c:otherwise>
                      </c:choose>
                    </span>
                    <span class="seat-number">Ghế ${seat.seatRow}${seat.seatNumber}</span>
                  </div>
                  <span class="seat-price">
                    <c:choose>
                      <c:when test="${seat.seatType == 'VIP'}">
                        <fmt:formatNumber value="${schedule.ticketPrice * 1.5}" type="number" groupingUsed="true"/>₫
                      </c:when>
                      <c:when test="${seat.seatType == 'COUPLE'}">
                        <fmt:formatNumber value="${schedule.ticketPrice * 2}" type="number" groupingUsed="true"/>₫
                      </c:when>
                      <c:otherwise>
                        <fmt:formatNumber value="${schedule.ticketPrice}" type="number" groupingUsed="true"/>₫
                      </c:otherwise>
                    </c:choose>
                  </span>
                </div>
              </c:forEach>
            </div>

            <div class="price-summary">
              <div class="price-row subtotal">
                <span>Tạm tính:</span>
                <span id="subtotalAmount"><fmt:formatNumber value="${subtotal}" type="number" groupingUsed="true"/>₫</span>
              </div>
              <c:if test="${discountAmount > 0}">
                <div class="price-row discount" id="discountRow">
                  <span>Giảm giá thành viên:</span>
                  <span id="discountAmount">-<fmt:formatNumber value="${discountAmount}" type="number" groupingUsed="true"/>₫</span>
                </div>
              </c:if>
              <div class="price-row total">
                <span>Tổng cộng:</span>
                <span id="totalAmount"><fmt:formatNumber value="${totalAmount}" type="number" groupingUsed="true"/>₫</span>
              </div>
            </div>
          </div>

          <!-- Phương thức thanh toán -->
          <div class="card">
            <div class="card-title">
              <i class="icon-payment"></i>
              Phương Thức Thanh Toán
            </div>

            <div class="payment-methods">
              <div class="payment-option">
                <input
                  type="radio"
                  id="cash"
                  name="paymentMethod"
                  value="CASH"
                  checked
                />
                <label for="cash" class="payment-label">
                  <div class="payment-info">
                    <span class="payment-name">Tiền mặt</span>
                    <span class="payment-desc"
                      >Thanh toán trực tiếp tại quầy</span
                    >
                  </div>
                </label>
              </div>

              <div class="payment-option">
                <input type="radio" id="qr" name="paymentMethod" value="QR" />
                <label for="qr" class="payment-label">
                  <div class="payment-info">
                    <span class="payment-name">QR Code</span>
                    <span class="payment-desc">Momo, ZaloPay, ViettelPay</span>
                  </div>
                </label>
              </div>
            </div>
          </div>
        </div>

        <div class="sidebar">
          <form class="payment-summary-card" action="${pageContext.request.contextPath}/PaymentServlet" method="post" id="paymentForm">
            <div class="summary-title">Tóm Tắt Đơn Hàng</div>

            <!-- Hidden inputs for data -->
            <input type="hidden" name="action" value="create" />
            <input type="hidden" name="selectedSeats" value="${selectedSeatsIds}" />
            <input type="hidden" name="memberCode" value="${memberCode}" />
            <input type="hidden" name="totalAmount" value="${totalAmount}" />

            <div class="summary-content" id="orderSummary">
              <!-- Hiển thị chi tiết ghế -->
              <c:forEach var="seat" items="${selectedSeats}" varStatus="loop">
                <div class="summary-item">
                  <span>Ghế ${seat.seatRow}${seat.seatNumber}
                    <c:choose>
                      <c:when test="${seat.seatType == 'VIP'}"> (VIP)</c:when>
                      <c:when test="${seat.seatType == 'COUPLE'}"> (Đôi)</c:when>
                      <c:otherwise> (Thường)</c:otherwise>
                    </c:choose>
                  </span>
                  <span>
                    <c:choose>
                      <c:when test="${seat.seatType == 'VIP'}">
                        <fmt:formatNumber value="${schedule.ticketPrice * 1.5}" type="number" groupingUsed="true"/>₫
                      </c:when>
                      <c:when test="${seat.seatType == 'COUPLE'}">
                        <fmt:formatNumber value="${schedule.ticketPrice * 2}" type="number" groupingUsed="true"/>₫
                      </c:when>
                      <c:otherwise>
                        <fmt:formatNumber value="${schedule.ticketPrice}" type="number" groupingUsed="true"/>₫
                      </c:otherwise>
                    </c:choose>
                  </span>
                </div>
              </c:forEach>

              <!-- Tạm tính -->
              <div class="summary-item">
                <span>Tạm tính:</span>
                <span><fmt:formatNumber value="${subtotal}" type="number" groupingUsed="true"/>₫</span>
              </div>

              <!-- Tổng cộng -->
              <div class="summary-item total">
                <span>Tổng cộng:</span>
                <span><fmt:formatNumber value="${totalAmount}" type="number" groupingUsed="true"/>₫</span>
              </div>
            </div>

            <div class="action-buttons">
              <button type="submit" class="confirm-btn" id="confirmPaymentBtn">
                Xác Nhận Thanh Toán
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/js/payment.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/payment-notification.js"></script>
  </body>
</html>
