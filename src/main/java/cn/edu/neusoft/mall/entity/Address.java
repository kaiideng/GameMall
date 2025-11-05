package cn.edu.neusoft.mall.entity;


public class Address {

  private String id;
  private String userId;
  private String province;
  private String city;
  private String district;
  private String detailAddress;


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


  public String getProvince() {
    return province;
  }

  public void setProvince(String province) {
    this.province = province;
  }


  public String getCity() {
    return city;
  }

  public void setCity(String city) {
    this.city = city;
  }


  public String getDistrict() {
    return district;
  }

  public void setDistrict(String district) {
    this.district = district;
  }


  public String getDetailAddress() {
    return detailAddress;
  }

  public void setDetailAddress(String detailAddress) {
    this.detailAddress = detailAddress;
  }

  @Override
  public String toString() {
    return "Address{" +
            "city='" + city + '\'' +
            ", id='" + id + '\'' +
            ", userId='" + userId + '\'' +
            ", province='" + province + '\'' +
            ", district='" + district + '\'' +
            ", detailAddress='" + detailAddress + '\'' +
            '}';
  }
}
