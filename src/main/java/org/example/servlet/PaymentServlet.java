package org.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.dao.SeatDAO;
import org.example.dao.TicketDAO;
import org.example.dao.UserDAO;
import org.example.dao.InvoiceDAO;
import org.example.model.*;

import java.io.IOException;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Date;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet
{
    private SeatDAO seatDAO = new SeatDAO();
    private TicketDAO ticketDAO = new TicketDAO();
    private UserDAO userDAO = new UserDAO();
    private InvoiceDAO invoiceDAO = new InvoiceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "displayPayment";
        }

        if (action.equals("displayPayment")) {
            try {
                displayPaymentPage(req, resp);
            } catch (ParseException e) {
                throw new RuntimeException(e);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        String action = req.getParameter("action");
        if (action == null) {
            action = "create";
        }

        if (action.equals("create")) {
            try {
                processPayment(req, resp);
            } catch (ParseException e) {
                throw new RuntimeException(e);
            }
        }
    }

    private void displayPaymentPage(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException, ParseException {
        // Lấy thông tin từ session
        HttpSession session = req.getSession();
        ScheduleScreening schedule = (ScheduleScreening) session.getAttribute("schedule");
        Room room = (Room) session.getAttribute("room");
        Movie movie = (Movie) session.getAttribute("movie");

        // Lấy thông tin ghế đã chọn và thông tin khác từ request parameters
        String selectedSeats = req.getParameter("selectedSeats");

        // Lấy thông tin chi tiết của các ghế đã chọn
        ArrayList<Seat> selectedSeatsList = new ArrayList<>();
        if (selectedSeats != null && !selectedSeats.isEmpty()) {
            String[] seatIds = selectedSeats.split(",");
            for (String seatId : seatIds) {
                Seat seat = seatDAO.getSeatById(Integer.parseInt(seatId.trim()));
                selectedSeatsList.add(seat);
            }
        }

        // Tính tổng tiền
        double totalAmount = 0;
        for (Seat seat : selectedSeatsList) {
            double seatPrice = schedule.getTicketPrice();
            if ("VIP".equals(seat.getSeatType())) {
                seatPrice *= 1.5;
            } else if ("COUPLE".equals(seat.getSeatType())) {
                seatPrice *= 2;
            }
            totalAmount += seatPrice;
        }

        // Set attributes để hiển thị trên JSP
        req.setAttribute("schedule", schedule);
        req.setAttribute("room", room);
        req.setAttribute("movie", movie);
        req.setAttribute("selectedSeats", selectedSeatsList);
        req.setAttribute("selectedSeatsIds", selectedSeats);
        req.setAttribute("subtotal", totalAmount);
        req.setAttribute("totalAmount", totalAmount);

        req.getRequestDispatcher("/view/sales/PaymentView.jsp").forward(req, resp);
    }

    private void processPayment(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException, ParseException {
        // Lấy thông tin từ request
        HttpSession session = req.getSession();
        ScheduleScreening schedule = (ScheduleScreening) session.getAttribute("schedule");

        String selectedSeatsIds = req.getParameter("selectedSeats");
        String paymentMethod = req.getParameter("paymentMethod");
        String totalAmountStr = req.getParameter("totalAmount");



        double totalAmount = Double.parseDouble(totalAmountStr);

        User currentEmployee = (User) session.getAttribute("user");

        // Tạo invoice
        Invoice invoice = new Invoice();
        invoice.setTotalAmount(totalAmount);
        invoice.setPaymentMethod(paymentMethod != null ? paymentMethod : "CASH");
        invoice.setInvoiceDate(new Date());
        invoice.setEmployee(currentEmployee); // Set employee

        // Lưu invoice và lấy ID
        int invoiceId = invoiceDAO.createInvoice(invoice);
        invoice.setId(invoiceId);

        // Tạo tickets cho từng ghế đã chọn
        String[] seatIds = selectedSeatsIds.split(",");
        ArrayList<Ticket> tickets = new ArrayList<>();
        double calculatedTotal = 0; // Để kiểm tra lại tổng tiền

        for (String seatId : seatIds) {
            if (seatId.trim().isEmpty())
                continue;

            Seat seat = seatDAO.getSeatById(Integer.parseInt(seatId.trim()));
            if (seat == null) {
                throw new RuntimeException("Không tìm thấy ghế với ID: " + seatId);
            }

            // Tính giá vé theo loại ghế
            double ticketPrice = schedule.getTicketPrice();
            if ("VIP".equals(seat.getSeatType())) {
                ticketPrice *= 1.5;
            } else if ("COUPLE".equals(seat.getSeatType())) {
                ticketPrice *= 2;
            }
            calculatedTotal += ticketPrice;

            Ticket ticket = new Ticket();
            ticket.setScheduleScreening(schedule);
            ticket.setSeat(seat);
            ticket.setPrice(ticketPrice);
            ticket.setBookingTime(new Date());

            // Lưu ticket
            int ticketId = ticketDAO.createTicket(ticket, invoiceId);
            ticket.setId(ticketId);
            tickets.add(ticket);
        }

        // Lưu thông tin vào session để hiển thị kết quả
        session.setAttribute("completedInvoice", invoice);
        session.setAttribute("completedTickets", tickets);

        // Set success flag để hiển thị alert
        req.setAttribute("paymentSuccess", true);
        req.setAttribute("successInvoice", invoice);
        req.setAttribute("successTickets", tickets);

        // Forward về PaymentView với success message
        displayPaymentPage(req, resp);

    }
}
