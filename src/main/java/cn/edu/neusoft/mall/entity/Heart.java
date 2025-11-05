package cn.edu.neusoft.mall.entity;


public class Heart {

  private String id;
  private String userId;
  private String gameId;
  private GamesInfo gameInfo;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }


  public String getUserId() {
    return userId;
  }

  public void setUserId(String userId) {
    this.userId = userId;
  }


  public String getGameId() {
    return gameId;
  }

  public void setGameId(String gameId) {
    this.gameId = gameId;
  }

  public GamesInfo getGameInfo() {
    return gameInfo;
  }

  public void setGameInfo(GamesInfo gameInfo) {
    this.gameInfo = gameInfo;
  }

  @Override
  public String toString() {
    return "Heart{" +
            "gameId='" + gameId + '\'' +
            ", id='" + id + '\'' +
            ", userId='" + userId + '\'' +
            ", gameinfo=" + gameInfo +
            '}';
  }
}
