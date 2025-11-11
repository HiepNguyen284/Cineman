package org.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.dao.SeatDAO;
import org.example.dao.TicketDAO;
import org.example.model.*;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;

@WebServlet("/SeatServlet")
public class SeatServlet extends HttpServlet
{
    private SeatDAO seatDAO = new SeatDAO();
    private TicketDAO ticketDAO = new TicketDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        String action = req.getParameter("action");
        if (action == null)
        {
            action = "list";
        }
        if (action.equals("list"))
        {
            try
            {
                getListSeat(req, resp);
            } catch (ParseException e)
            {
                throw new RuntimeException(e);
            }
        }
    }

    public void getListSeat(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException, ParseException
    {
        ArrayList<Seat> seats = seatDAO.getListSeatByRoomId(Integer.parseInt(req.getParameter("roomId")));

        int scheduleId = Integer.parseInt(req.getParameter("scheduleId"));
        String dateStr = req.getParameter("screeningDate");
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date screeningDate = sdf.parse(dateStr);
        String startTime = req.getParameter("startTime");
        String endTime = req.getParameter("endTime");
        int availableSeats = Integer.parseInt(req.getParameter("availableSeats"));
        double ticketPrice = Double.parseDouble(req.getParameter("ticketPrice"));

        int roomId = Integer.parseInt(req.getParameter("roomId"));
        String roomName = req.getParameter("roomName");
        int roomTotalSeats = Integer.parseInt(req.getParameter("roomTotalSeats"));

        Room room = new Room(roomId, roomName, roomTotalSeats);
        room.setSeats(seats);

        int movieId = Integer.parseInt(req.getParameter("movieId"));
        String movieTitle = req.getParameter("movieTitle");
        String movieGenre = req.getParameter("movieGenre");
        int movieDuration = Integer.parseInt(req.getParameter("movieDuration"));

        Movie movie = new Movie(movieId, movieTitle, movieGenre, movieDuration);

        ScheduleScreening scheduleScreening = new ScheduleScreening(scheduleId, movie, room, screeningDate, startTime,
                endTime, ticketPrice, availableSeats);

        // Gắn status cho ghế
        ArrayList<Ticket> tickets = ticketDAO.getListTicketByScheduleId(scheduleScreening.getId());
        for (Seat seat : seats)
        {
            seat.setStatus("available");
            for (Ticket ticket : tickets)
            {
                if (seat.getId() == ticket.getSeat().getId())
                {
                    seat.setStatus("SOLD");
                    break;
                }
            }
        }

        HttpSession session = req.getSession();
        session.setAttribute("schedule", scheduleScreening);
        session.setAttribute("room", room);
        session.setAttribute("movie", movie);
        req.setAttribute("seats", seats);
        req.setAttribute("room", room);
        req.setAttribute("movie", movie);

        req.getRequestDispatcher("/view/sales/SelectSeatView.jsp").forward(req, resp);
    }
}
