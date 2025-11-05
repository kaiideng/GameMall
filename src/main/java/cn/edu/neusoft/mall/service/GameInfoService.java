package cn.edu.neusoft.mall.service;

import cn.edu.neusoft.mall.entity.GamesInfo;

import java.util.Date;
import java.util.List;

public interface GameInfoService {
    List<GamesInfo> listAllGames();
    public List<GamesInfo> searchGamesListByGameName(String gameName);
    List<GamesInfo> searchGamesListByType(String typeId);
    public GamesInfo searchGamesListByGameId(String gameId) throws Exception;
    public List<GamesInfo> searchGamesByReleaseDate(Date releaseDate) throws Exception;
    public List<GamesInfo> searchGamesListByplatformId(String platformId);
    public List<GamesInfo> filterGames(String typeId, String yearId, String platformId);
}
