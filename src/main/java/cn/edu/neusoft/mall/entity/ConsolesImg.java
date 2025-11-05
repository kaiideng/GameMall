package cn.edu.neusoft.mall.entity;


public class ConsolesImg {

  private String id;
  private String consoles;
  private String img;
  private String img2;
  private String img3;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }


  public String getConsoles() {
    return consoles;
  }

  public void setConsoles(String consoles) {
    this.consoles = consoles;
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

  @Override
  public String toString() {
    return "ConsolesImg{" +
            "consoles='" + consoles + '\'' +
            ", id='" + id + '\'' +
            ", img='" + img + '\'' +
            ", img2='" + img2 + '\'' +
            ", img3='" + img3 + '\'' +
            '}';
  }
}
