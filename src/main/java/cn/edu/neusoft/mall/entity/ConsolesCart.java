package cn.edu.neusoft.mall.entity;


public class ConsolesCart {

  private String id;
  private String userId;
  private String consolesId;
  private int consolesCount;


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


  public String getConsolesId() {
    return consolesId;
  }

  public void setConsolesId(String consolesId) {
    this.consolesId = consolesId;
  }


  public int getConsolesCount() {
    return consolesCount;
  }

  public void setConsolesCount(int consolesCount) {
    this.consolesCount = consolesCount;
  }

}
