package cn.edu.neusoft.mall.entity;


public class GamesImg {

  private String id;
  private String game_name;
  private String img;
  private String img2;
  private String img3;
  private String img4;
  private String img5;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }

  public String getGame_name() {
    return game_name;
  }

  public void setGame_name(String game_name) {
    this.game_name = game_name;
  }

  public String getImg() {
    return img;
  }

  public void setImg(String img) {
    this.img = img;
  }


  public String getImg2() {
    return img2;
  }

  public void setImg2(String img2) {
    this.img2 = img2;
  }


  public String getImg3() {
    return img3;
  }

  public void setImg3(String img3) {
    this.img3 = img3;
  }


  public String getImg4() {
    return img4;
  }

  public void setImg4(String img4) {
    this.img4 = img4;
  }


  public String getImg5() {
    return img5;
  }

  public void setImg5(String img5) {
    this.img5 = img5;
  }

  @Override
  public String toString() {
    return "GamesImg{" +
            "game_name='" + game_name + '\'' +
            ", id='" + id + '\'' +
            ", img='" + img + '\'' +
            ", img2='" + img2 + '\'' +
            ", img3='" + img3 + '\'' +
            ", img4='" + img4 + '\'' +
            ", img5='" + img5 + '\'' +
            '}';
  }
}
