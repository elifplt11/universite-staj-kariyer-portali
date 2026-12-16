<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, dao.StajDao, model.StajIlani" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Üniversite Staj ve Kariyer Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2 class="mb-4">Aktif Staj İlanları</h2>
    <%
        String durum = request.getParameter("durum");
        if ("basarili".equals(durum)) {
    %>
        <div class="alert alert-success">Staj başvurunuz başarıyla alındı!</div>
    <% } else if ("mukerrer_basvuru".equals(durum)) { %>
        <div class="alert alert-warning">Bu ilana daha önce başvuru yaptınız.</div>
    <% } %>

    <table class="table table-bordered table-striped bg-white">
        <thead class="table-dark">
            <tr>
                <th>Şirket Adı</th>
                <th>Pozisyon</th>
                <th>Şehir</th>
                <th>Kontenjan</th>
                <th>Son Başvuru</th>
                <th>İşlem</th>
            </tr>
        </thead>
        <tbody>
        <%
            StajDao dao = new StajDao();
            List<StajIlani> ilanlar = dao.aktifIlanlariGetir();
            for (StajIlani ilan : ilanlar) {
        %>
            <tr>
                <td><%= ilan.getSirketAdi() %></td>
                <td><%= ilan.getPozisyon() %></td>
                <td><%= ilan.getSehir() %></td>
                <td><%= ilan.getKontenjan() %></td>
                <td><%= ilan.getSonBasvuruTarihi() %></td>
                <td>
                    <form action="basvuru-yap" method="post">
                        <input type="hidden" name="ogrenciId" value="1">
                        <input type="hidden" name="ilanId" value="<%= ilan.getIlanId() %>">
                        <button type="submit" class="btn btn-primary btn-sm">Başvur</button>
                    </form>
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
