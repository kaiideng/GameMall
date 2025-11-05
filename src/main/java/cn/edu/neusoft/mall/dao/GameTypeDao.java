package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.mall.entity.GamesType;

import java.util.List;

public interface GameTypeDao {
    GamesType getGameTypeByTypeId(String Id) throws Exception;
    public List<GamesType> getGameTypeListByTypeId(String Id);
}
