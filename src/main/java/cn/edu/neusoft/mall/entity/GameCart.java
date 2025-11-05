package cn.edu.neusoft.mall.entity;


public class GameCart {

  private String id;
  private String userId;
  private String gameId;
  private int gameCount;
  private GamesInfo gameInfo;
  private GameConsoles gameConsoles;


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


  public int getGameCount() {
    return gameCount;
  }

  public void setGameCount(int gameCount) {
    this.gameCount = gameCount;
  }

  public GamesInfo getGameInfo() {
    return gameInfo;
  }

  public void setGameInfo(GamesInfo gameInfo) {
    this.gameInfo = gameInfo;
  }

  public GameConsoles getGameConsoles() {
    return gameConsoles;
  }

  public void setGameConsoles(GameConsoles gameConsoles) {
    this.gameConsoles = gameConsoles;
  }

  @Override
  public String toString() {
    return "GameCart{" +
            "gameConsoles=" + gameConsoles +
            ", id='" + id + '\'' +
            ", userId='" + userId + '\'' +
            ", gameId='" + gameId + '\'' +
            ", gameCount=" + gameCount +
            ", gameInfo=" + gameInfo +
            '}';
  }
}
