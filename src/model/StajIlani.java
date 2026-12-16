package model;

import java.sql.Date;

public class StajIlani {
    private int ilanId;
    private String sirketAdi;
    private String pozisyon;
    private String sehir;
    private int kontenjan;
    private Date sonBasvuruTarihi;

    public StajIlani() {}

    public StajIlani(int ilanId, String sirketAdi, String pozisyon, String sehir, int kontenjan, Date sonBasvuruTarihi) {
        this.ilanId = ilanId;
        this.sirketAdi = sirketAdi;
        this.pozisyon = pozisyon;
        this.sehir = sehir;
        this.kontenjan = kontenjan;
        this.sonBasvuruTarihi = sonBasvuruTarihi;
    }

    public int getIlanId() { return ilanId; }
    public void setIlanId(int ilanId) { this.ilanId = ilanId; }

    public String getSirketAdi() { return sirketAdi; }
    public void setSirketAdi(String sirketAdi) { this.sirketAdi = sirketAdi; }

    public String getPozisyon() { return pozisyon; }
    public void setPozisyon(String pozisyon) { this.pozisyon = pozisyon; }

    public String getSehir() { return sehir; }
    public void setSehir(String sehir) { this.sehir = sehir; }

    public int getKontenjan() { return kontenjan; }
    public void setKontenjan(int kontenjan) { this.kontenjan = kontenjan; }

    public Date getSonBasvuruTarihi() { return sonBasvuruTarihi; }
    public void setSonBasvuruTarihi(Date sonBasvuruTarihi) { this.sonBasvuruTarihi = sonBasvuruTarihi; }
}
