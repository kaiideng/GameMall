package cn.edu.neusoft.mall.entity;


public class GamesType {

  private String id;
  private String typeName;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }


  public String getTypeName() {
    return typeName;
  }

  public void setTypeName(String typeName) {
    this.typeName = typeName;
  }

  @Override
  public String toString() {
    return "GamesType{" +
            "id=" + id +
            ", typeName='" + typeName + '\'' +
            '}';
  }
}
