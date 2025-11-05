package cn.edu.neusoft.mall.entity;


import java.util.Date;

public class GameConsoles {

  private long id;
  private String name;
  private String manufacturer;
  private Date releaseDate;
  private double price;
  private String consolesId;
  private ConsolesImg consolesImg;

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public String getManufacturer() {
        return manufacturer;
    }

    public void setManufacturer(String manufacturer) {
        this.manufacturer = manufacturer;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public Date getReleaseDate() {
        return releaseDate;
    }

    public void setReleaseDate(Date releaseDate) {
        this.releaseDate = releaseDate;
    }

    public String getConsolesId() {
        return consolesId;
    }

    public void setConsolesId(String consolesId) {
        this.consolesId = consolesId;
    }

    public ConsolesImg getConsolesImg() {
        return consolesImg;
    }

    public void setConsolesImg(ConsolesImg consolesImg) {
        this.consolesImg = consolesImg;
    }

    @Override
    public String toString() {
        return "GameConsoles{" +
                "consolesId='" + consolesId + '\'' +
                ", id=" + id +
                ", name='" + name + '\'' +
                ", manufacturer='" + manufacturer + '\'' +
                ", releaseDate=" + releaseDate +
                ", price=" + price +
                ", consolesImg=" + consolesImg +
                '}';
    }
}
