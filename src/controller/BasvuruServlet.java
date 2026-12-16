package controller;

import dao.StajDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/basvuru-yap")
public class BasvuruServlet extends HttpServlet {
    private final StajDao stajDao = new StajDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        int ogrenciId = Integer.parseInt(request.getParameter("ogrenciId"));
        int ilanId = Integer.parseInt(request.getParameter("ilanId"));

        try {
            boolean basarili = stajDao.basvuruYap(ogrenciId, ilanId);
            if (basarili) {
                response.sendRedirect("ilanlar.jsp?durum=basarili");
            } else {
                response.sendRedirect("ilanlar.jsp?durum=hata");
            }
        } catch (SQLException e) {
            response.sendRedirect("ilanlar.jsp?durum=mukerrer_basvuru");
        }
    }
}
