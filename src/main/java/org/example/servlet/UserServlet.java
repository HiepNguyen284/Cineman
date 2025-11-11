package org.example.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.dao.UserDAO;
import org.example.model.User;

import java.io.IOException;
import java.util.Date;

@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet
{
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        String action = req.getParameter("action");

        if (action.equals("login"))
        {
            checkLogin(req, resp);
        } else if (action.equals("registerMember"))
        {
            registerMember(req, resp);
        }
    }

    public void checkLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        User userCheck = new User(req.getParameter("username"), req.getParameter("password"));
        User user = userDAO.checkLogin(userCheck);

        if (user != null)
        {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);
            if (user.getRole().equals("customer"))
            {
                resp.sendRedirect("view/customer/CustomerHomeView.jsp");
            } else
            {
                resp.sendRedirect("view/sales/SalesHomeView.jsp");
            }
        } else
        {
            req.setAttribute("error", "Sai tên đăng nhập hoặc mật khẩu!");
            req.getRequestDispatcher("view/LoginView.jsp").forward(req, resp);
        }
    }

    public void registerMember(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        int id = Integer.parseInt(req.getParameter("id"));
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String birthDate = req.getParameter("birthDate");
        String address = req.getParameter("address");

        User user = new User(id, fullname, email, phone, java.sql.Date.valueOf(birthDate), address);

        boolean checkRegisterMember = userDAO.registerMember(user);

        if (checkRegisterMember)
        {
            req.setAttribute("message", "Đăng ký thành viên thành công!");
            req.setAttribute("registerSuccess", true);
        } else
        {
            req.setAttribute("message", "Đăng ký thất bại, vui lòng thử lại.");
            req.setAttribute("registerSuccess", false);
        }
        req.getRequestDispatcher("/view/customer/RegisterMemberView.jsp").forward(req, resp);
    }
}