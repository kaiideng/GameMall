package cn.edu.neusoft.mall.entity;


import cn.edu.neusoft.mall.dao.GamesInfoDao;

public class OrderItem {

  private String id;
  private String orderId;
  private String gameId;
  private int count;
  private GamesInfo gamesInfo;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }


  public String getOrderId() {
    return orderId;
  }

  public void setOrderId(String orderId) {
    this.orderId = orderId;
  }

  public String getGameId() {
    return gameId;
  }

  public void setGameId(String gameId) {
    this.gameId = gameId;
  }

  public int getCount() {
    return count;
  }

  public void setCount(int count) {
    this.count = count;
  }

  public GamesInfo getGamesInfo() {
    return gamesInfo;
  }

  public void setGamesInfo(GamesInfo gamesInfo) {
    this.gamesInfo = gamesInfo;
  }

  @Override
  public String toString() {
    return "OrderItem{" +
            "count=" + count +
            ", id='" + id + '\'' +
            ", orderId='" + orderId + '\'' +
            ", skuId='" + gameId + '\'' +
            ", gamesInfo=" + gamesInfo +
            '}';
  }
}
