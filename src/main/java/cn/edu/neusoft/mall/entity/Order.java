package cn.edu.neusoft.mall.entity;


import java.util.Date;
import java.util.List;

public class Order {

  private String id;
  private Date createAt;
  private double totalPrice;
  private String userId;
  private int totalCount;
  private int state;
  private String address;
  private List<OrderItem> orderItemList;


  public String getAddress() {
    return address;
  }

  public void setAddress(String address) {
    this.address = address;
  }

  public Date getCreateAt() {
    return createAt;
  }

  public void setCreateAt(Date createAt) {
    this.createAt = createAt;
  }

  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }

  public int getState() {
    return state;
  }

  public void setState(int state) {
    this.state = state;
  }

  public int getTotalCount() {
    return totalCount;
  }

  public void setTotalCount(int totalCount) {
    this.totalCount = totalCount;
  }

  public double getTotalPrice() {
    return totalPrice;
  }

  public void setTotalPrice(double totalPrice) {
    this.totalPrice = totalPrice;
  }

  public String getUserId() {
    return userId;
  }

  public void setUserId(String userId) {
    this.userId = userId;
  }

  public List<OrderItem> getOrderItemList() {
    return orderItemList;
  }

  public void setOrderItemList(List<OrderItem> orderItemList) {
    this.orderItemList = orderItemList;
  }

  @Override
  public String toString() {
    return "Order{" +
            "address='" + address + '\'' +
            ", id='" + id + '\'' +
            ", createAt=" + createAt +
            ", totalPrice=" + totalPrice +
            ", userId='" + userId + '\'' +
            ", totalCount=" + totalCount +
            ", state=" + state +
            ", orderItemList=" + orderItemList +
            '}';
  }
}
