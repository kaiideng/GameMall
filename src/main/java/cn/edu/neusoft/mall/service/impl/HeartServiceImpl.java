package cn.edu.neusoft.mall.service.impl;



import cn.edu.neusoft.mall.dao.GameCartDao;
import cn.edu.neusoft.mall.dao.HeartDao;
import cn.edu.neusoft.mall.dao.impl.GameCartDaoImpl;
import cn.edu.neusoft.mall.dao.impl.HeartDaoImpl;
import cn.edu.neusoft.mall.entity.*;
import cn.edu.neusoft.mall.service.GameInfoService;
import cn.edu.neusoft.mall.service.HeartService;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

public class HeartServiceImpl implements HeartService {
    GameInfoService gameInfoService = new GameInfoServiceImpl();
    GameCartDao gameCartDao = new GameCartDaoImpl();
    HeartDao heartDao = new HeartDaoImpl();

    @Override
    public List<Heart> listAllGameHeart(String userId) {
        return heartDao.getHeartList(userId).stream().map(Heart -> {
            GamesInfo gameInfo = null;
            try {
                gameInfo = gameInfoService.searchGamesListByGameId(Heart.getGameId());}
            catch (Exception e) {
                throw new RuntimeException(e);
            }
            if (gameInfo != null) {
                Heart.setGameInfo(gameInfo);
            }
            return Heart;
        }).collect(Collectors.toList());
    }


    @Override
    public int addToGameHeart(Heart heart) {
        Heart exsitCart = heartDao.selectByGameAndUser(heart.getUserId(), heart.getGameId());
        if (exsitCart == null) {
            heart.setId(UUID.randomUUID().toString());;
            heartDao.insert(heart);
        }
        return 0;
    }

    @Override
    public Heart getGameHeartId(String id) throws Exception {
        Heart heart = heartDao.getById(id);
        if (heart != null) {
            GamesInfo gameInfo = gameInfoService.searchGamesListByGameId(heart.getGameId());
            heart.setGameInfo(gameInfo);
        }
        return heart;
    }

    @Override
    public int deleteHeart(String id) {
        if (id == null) {
            return 0;
        }
        return heartDao.deleteById(id);
    }

}