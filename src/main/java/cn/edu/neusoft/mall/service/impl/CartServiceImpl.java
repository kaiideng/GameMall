package cn.edu.neusoft.mall.service.impl;



import cn.edu.neusoft.mall.dao.GameCartDao;
import cn.edu.neusoft.mall.dao.impl.GameCartDaoImpl;
import cn.edu.neusoft.mall.entity.ConsolesCart;
import cn.edu.neusoft.mall.entity.GameCart;
import cn.edu.neusoft.mall.entity.GameConsoles;
import cn.edu.neusoft.mall.entity.GamesInfo;
import cn.edu.neusoft.mall.service.CartService;
import cn.edu.neusoft.mall.service.GameConsolesService;
import cn.edu.neusoft.mall.service.GameInfoService;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

public class CartServiceImpl implements CartService {
    GameInfoService gameInfoService = new GameInfoServiceImpl();
    GameCartDao gameCartDao = new GameCartDaoImpl();

    @Override
    public List<GameCart> listAllGameCart(String userId) {
        return gameCartDao.getCartList(userId).stream().map(Cart -> {
            GamesInfo gameInfo = null;
            try {
                gameInfo = gameInfoService.searchGamesListByGameId(Cart.getGameId());}
             catch (Exception e) {
                throw new RuntimeException(e);
            }
            if (gameInfo != null) {
                Cart.setGameInfo(gameInfo);
            }
            return Cart;
        }).collect(Collectors.toList());
    }


    @Override
    public int addToGameCart(GameCart cart) {
        int i = 0;
        GameCart exsitCart = gameCartDao.selectByGameAndUser(cart.getUserId(), cart.getGameId());
        if (exsitCart == null) {
            cart.setId(UUID.randomUUID().toString());
            cart.setGameCount(1);
            i = gameCartDao.insert(cart);
        } else {
            exsitCart.setGameCount(exsitCart.getGameCount() + 1);
            i = gameCartDao.updateById(exsitCart);
        }
        return i;
    }
    @Override
    public int addToConsolesCart(GameCart cart) {
        int i = 0;
        GameCart exsitCart = gameCartDao.selectByGameAndUser(cart.getUserId(), cart.getGameId());
        if (exsitCart == null) {
            cart.setId(UUID.randomUUID().toString());
            cart.setGameCount(1);
            i = gameCartDao.insert(cart);
        } else {
            exsitCart.setGameCount(exsitCart.getGameCount() + 1);
            i = gameCartDao.updateById(exsitCart);
        }
        return i;
    }


    @Override
    public GameCart getGameCartId(String id) throws Exception {
        GameCart cart = gameCartDao.getById(id);
        if (cart != null) {
            GamesInfo gameInfo = gameInfoService.searchGamesListByGameId(cart.getGameId());
            cart.setGameInfo(gameInfo);
        }
        return cart;
    }


    @Override
    public int updateGameCart(GameCart cart) throws Exception {
        if (cart == null || cart.getId() == null) {
            return 0;
        }
        GamesInfo gameInfo = gameInfoService.searchGamesListByGameId(cart.getGameId());
        if (gameInfo == null) {
            throw new IllegalArgumentException("商品不存在: " + cart.getGameId());
        }
        return gameCartDao.updateById(cart);
    }

    @Override
    public int deleteGameCart(String id) {
        if (id == null) {
            return 0;
        }
        return gameCartDao.deleteById(id);
    }

}