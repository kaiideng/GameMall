package cn.edu.neusoft.mall.entity;


import java.util.Date;
import java.util.List;

public class GamesInfo {

  private String id;
  private String gameId;
  private String gameName;
  private String chineseName;
  private Date releaseDate;
  private String developer;
  private String positiveRate;
  private String platform;
  private String price;
  private String gametype_id;
  private GamesType gamesType;
  private GamesImg gameImg;
  private List<GamesType> gamesTypeList;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }


  public String getGameId() {
    return gameId;
  }

  public void setGameId(String gameId) {
    this.gameId = gameId;
  }


  public String getGameName() {
    return gameName;
  }

  public void setGameName(String gameName) {
    this.gameName = gameName;
  }


  public String getChineseName() {
    return chineseName;
  }

  public void setChineseName(String chineseName) {
    this.chineseName = chineseName;
  }



  public Date getReleaseDate() {
    return releaseDate;
  }

  public void setReleaseDate(Date releaseDate) {
    this.releaseDate = releaseDate;
  }


  public String getDeveloper() {
    return developer;
  }

  public void setDeveloper(String developer) {
    this.developer = developer;
  }


  public String getPositiveRate() {
    return positiveRate;
  }

  public void setPositiveRate(String positiveRate) {
    this.positiveRate = positiveRate;
  }


  public String getPlatform() {
    return platform;
  }

  public void setPlatform(String platform) {
    this.platform = platform;
  }


  public String getPrice() {
    return price;
  }

  public void setPrice(String price) {
    this.price = price;
  }

  public String getGametype_id() {
    return gametype_id;
  }

  public void setGametype_id(String gametype_id) {
    this.gametype_id = gametype_id;
  }

  public GamesType getGamesType() {
    return gamesType;
  }

  public void setGamesType(GamesType gamesType) {
    this.gamesType = gamesType;
  }

  public GamesImg getGameImg() {
    return gameImg;
  }

  public void setGameImg(GamesImg gameImg) {
    this.gameImg = gameImg;
  }

  public List<GamesType> getGamesTypeList() {
    return gamesTypeList;
  }

  public void setGamesTypeList(List<GamesType> gamesTypeList) {
    this.gamesTypeList = gamesTypeList;
  }

  @Override
  public String toString() {
    return "GamesInfo{" +
            "chineseName='" + chineseName + '\'' +
            ", id='" + id + '\'' +
            ", gameId='" + gameId + '\'' +
            ", gameName='" + gameName + '\'' +
            ", releaseDate=" + releaseDate +
            ", developer='" + developer + '\'' +
            ", positiveRate='" + positiveRate + '\'' +
            ", platform='" + platform + '\'' +
            ", price='" + price + '\'' +
            ", gametype_id='" + gametype_id + '\'' +
            ", gamesType=" + gamesType +
            ", gameImg=" + gameImg +
            ", gamesTypeList=" + gamesTypeList +
            '}';
  }
}
