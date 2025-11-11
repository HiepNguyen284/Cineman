package org.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.dao.MovieDAO;
import org.example.model.Movie;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/MovieServlet")
public class MovieServlet extends HttpServlet {
    private MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if(action == null) {
            action = "list";
        }
        if(action.equals("list")) {
            getListMovie(req, resp);
        } else if(action.equals("search")) {
            searchMovieByTitle(req, resp);
        }
    }

    public void getListMovie(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ArrayList<Movie> movies = movieDAO.getListMovie();
        req.setAttribute("movies", movies);
        req.getRequestDispatcher("/view/sales/TicketSellingView.jsp").forward(req, resp);
    }

    public void searchMovieByTitle(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String movieTitle = req.getParameter("movieTitle");
        ArrayList<Movie> movies = movieDAO.searchMovieByTitle(movieTitle);
        req.setAttribute("movies", movies);
        req.setAttribute("searchKeyword", movieTitle);
        req.getRequestDispatcher("/view/sales/TicketSellingView.jsp").forward(req, resp);
    }
}
