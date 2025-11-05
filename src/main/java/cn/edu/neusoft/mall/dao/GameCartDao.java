package cn.edu.neusoft.mall.dao;


import cn.edu.neusoft.mall.entity.GameCart;

import java.util.List;

public interface GameCartDao {
    public List<GameCart> getCartList(String userId);
    GameCart selectByGameAndUser(String userId, String skuId);
    int insert(GameCart Cart);
    public GameCart getById(String id);
    public int updateById(GameCart row);
    public int deleteById(String id);
}
