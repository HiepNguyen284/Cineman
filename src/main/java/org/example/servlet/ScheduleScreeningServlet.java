package org.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.dao.ScheduleScreeningDAO;
import org.example.model.Movie;
import org.example.model.ScheduleScreening;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/ScheduleScreeningServlet")
public class ScheduleScreeningServlet extends HttpServlet {
    private ScheduleScreeningDAO scheduleScreeningDAO = new ScheduleScreeningDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if(action == null) {
            action = "list";
        }
        if(action.equals("list")) {
            getListScheduleScreeningByMovieId(req, resp);
        }
    }

    public void getListScheduleScreeningByMovieId(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int movieId = Integer.parseInt(req.getParameter("movieId"));
        ArrayList<ScheduleScreening> scheduleScreenings = scheduleScreeningDAO.getListScheduleScreeningByMovieId(movieId);
        req.setAttribute("scheduleScreenings", scheduleScreenings);

        HttpSession session = req.getSession();
        Movie movie = new Movie(Integer.parseInt(req.getParameter("movieId")), req.getParameter("movieTitle"), req.getParameter("movieGenre"), Integer.parseInt(req.getParameter("movieDuration")));
        session.setAttribute("movie", movie);

        req.getRequestDispatcher("/view/sales/ShowtimeView.jsp").forward(req, resp);
    }
}
