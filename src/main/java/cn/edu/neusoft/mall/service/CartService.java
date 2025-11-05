package cn.edu.neusoft.mall.service;


import cn.edu.neusoft.mall.entity.ConsolesCart;
import cn.edu.neusoft.mall.entity.GameCart;

import java.util.List;

public interface CartService {
    public List<GameCart> listAllGameCart(String userId);


    int addToGameCart(GameCart Cart);

    int addToConsolesCart(GameCart cart);

    GameCart getGameCartId(String id) throws Exception;

    public int updateGameCart(GameCart cart) throws Exception;

    public int deleteGameCart(String id);
}
