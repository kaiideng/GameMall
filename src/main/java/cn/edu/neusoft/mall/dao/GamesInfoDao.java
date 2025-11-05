package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.mall.entity.GamesInfo;

import java.util.Date;
import java.util.List;

public interface GamesInfoDao {
    public GamesInfo searchInfoByGamesId(String gameId) throws Exception;
    public List<GamesInfo> getInfoById(String Id);
    public List<GamesInfo> searchGamesList();
    public GamesInfo selectById(String id) throws Exception;
    public List<GamesInfo> searchGamesByTypeId(String typeId);
    public List<GamesInfo> searchGamesByGamesName(String gameName);
    public List<GamesInfo> searchInfoByReleaseDate(Date releaseDate);
    public List<GamesInfo> searchGamesByplatformId(String platformId);
    public List<GamesInfo> filterGames(String typeId, String yearId, String platformId);

}
