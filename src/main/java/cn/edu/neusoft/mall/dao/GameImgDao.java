package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.mall.entity.GamesImg;
import cn.edu.neusoft.mall.entity.GamesType;

public interface GameImgDao {
    GamesImg getGameImgByGameId(String Id) throws Exception;
}
