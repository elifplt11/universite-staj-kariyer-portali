package dao;

import model.StajIlani;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StajDao {

    public List<StajIlani> aktifIlanlariGetir() throws SQLException {
        List<StajIlani> ilanListesi = new ArrayList<>();
        String sql = "SELECT ilan_id, sirket_adi, pozisyon, sehir, kontenjan, son_basvuru_tarihi FROM staj_ilanlari WHERE aktif_mi = TRUE ORDER BY son_basvuru_tarihi ASC";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                StajIlani ilan = new StajIlani(
                    rs.getInt("ilan_id"),
                    rs.getString("sirket_adi"),
                    rs.getString("pozisyon"),
                    rs.getString("sehir"),
                    rs.getInt("kontenjan"),
                    rs.getDate("son_basvuru_tarihi")
                );
                ilanListesi.add(ilan);
            }
        }
        return ilanListesi;
    }

    public boolean basvuruYap(int ogrenciId, int ilanId) throws SQLException {
        String sql = "INSERT INTO basvurular (ogrenci_id, ilan_id, durum) VALUES (?, ?, 'İnceleniyor')";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, ogrenciId);
            ps.setInt(2, ilanId);
            return ps.executeUpdate() > 0;
        }
    }
}
