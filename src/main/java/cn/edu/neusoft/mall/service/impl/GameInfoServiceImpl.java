package cn.edu.neusoft.mall.service.impl;

import cn.edu.neusoft.mall.dao.GameConsolesDao;
import cn.edu.neusoft.mall.dao.GameImgDao;
import cn.edu.neusoft.mall.dao.GameTypeDao;
import cn.edu.neusoft.mall.dao.GamesInfoDao;
import cn.edu.neusoft.mall.dao.impl.GameConsolesDaoImpl;
import cn.edu.neusoft.mall.dao.impl.GameImgDaoImpl;
import cn.edu.neusoft.mall.dao.impl.GameTypeDaoImpl;
import cn.edu.neusoft.mall.dao.impl.GamesInfoDaoImpl;
import cn.edu.neusoft.mall.entity.GamesImg;
import cn.edu.neusoft.mall.entity.GamesInfo;
import cn.edu.neusoft.mall.entity.GamesType;
import cn.edu.neusoft.mall.service.GameInfoService;

import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

public class GameInfoServiceImpl implements GameInfoService {
    private GamesInfoDao gamesInfoDao=new GamesInfoDaoImpl();
    private GameTypeDao gameTypeDao = new GameTypeDaoImpl();
    private GameImgDao gameImgDao = new GameImgDaoImpl();
    private GameConsolesDao gameConsolesDao=new GameConsolesDaoImpl();

    @Override
    public List<GamesInfo> listAllGames() {
        List<GamesInfo> gamesList = gamesInfoDao.searchGamesList();
        if (gamesList != null && !gamesList.isEmpty()) {
            return gamesList.stream().map(game -> {
                GamesType types = null;
                GamesImg gameImg = null;
                try {
                    types = gameTypeDao.getGameTypeByTypeId(game.getGametype_id());
                    gameImg = gameImgDao.getGameImgByGameId(game.getGameId());
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
                game.setGamesType(types);
                game.setGameImg(gameImg);
                return game;
            }).collect(Collectors.toList());
        }
        return gamesList;
    }

    @Override
    public List<GamesInfo> searchGamesListByType(String typeId){
        List<GamesInfo> gamesList = gamesInfoDao.searchGamesByTypeId(typeId);
        if (gamesList != null && !gamesList.isEmpty()) {
            return gamesList.stream().map(game -> {
                GamesType types = null;
                GamesImg gameImg = null;
                try {
                    types = gameTypeDao.getGameTypeByTypeId(game.getGametype_id());
                    gameImg = gameImgDao.getGameImgByGameId(game.getGameId());
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
                game.setGamesType(types);
                game.setGameImg(gameImg);
                return game;
            }).collect(Collectors.toList());
        }
        return gamesList;
    }

    @Override
    public List<GamesInfo> searchGamesListByplatformId(String platformId){
        List<GamesInfo> gamesList = gamesInfoDao.searchGamesByplatformId(platformId);
        if (gamesList != null && !gamesList.isEmpty()) {
            return gamesList.stream().map(game -> {
                GamesType types = null;
                GamesImg gameImg = null;
                try {
                    types = gameTypeDao.getGameTypeByTypeId(game.getGametype_id());
                    gameImg = gameImgDao.getGameImgByGameId(game.getGameId());
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
                game.setGamesType(types);
                game.setGameImg(gameImg);
                return game;
            }).collect(Collectors.toList());
        }
        return gamesList;
    }
    @Override
    public List<GamesInfo> searchGamesListByGameName(String gameName){
        List<GamesInfo> gamesList = gamesInfoDao.searchGamesByGamesName(gameName);
        if (gamesList != null && !gamesList.isEmpty()) {
            return gamesList.stream().map(game -> {
                GamesType types = null;
                GamesImg gameImg = null;
                try {
                    types = gameTypeDao.getGameTypeByTypeId(game.getGametype_id());
                    gameImg = gameImgDao.getGameImgByGameId(game.getGameId());
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
                game.setGamesType(types);
                game.setGameImg(gameImg);
                return game;
            }).collect(Collectors.toList());
        }
        return gamesList;
    }
    @Override
    public GamesInfo searchGamesListByGameId(String gameId) throws Exception {
        GamesInfo games= gamesInfoDao.searchInfoByGamesId(gameId);
        games.setGamesType(gameTypeDao.getGameTypeByTypeId(games.getGametype_id()));
        games.setGameImg(gameImgDao.getGameImgByGameId(games.getGameId()));
        return games;
    }

    @Override
    public List<GamesInfo> searchGamesByReleaseDate(Date releaseDate){
        List<GamesInfo> gamesList = gamesInfoDao.searchInfoByReleaseDate(releaseDate);
        if (gamesList != null && !gamesList.isEmpty()) {
            return gamesList.stream().map(game -> {
                GamesType types = null;
                GamesImg gameImg = null;
                try {
                    types = gameTypeDao.getGameTypeByTypeId(game.getGametype_id());
                    gameImg = gameImgDao.getGameImgByGameId(game.getGameId());
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
                game.setGamesType(types);
                game.setGameImg(gameImg);
                return game;
            }).collect(Collectors.toList());
        }
        return gamesList;
}
    @Override
    public List<GamesInfo> filterGames(String typeId, String yearId, String platformId) {
        List<GamesInfo> gamesList=gamesInfoDao.filterGames(typeId, yearId, platformId);
        if (gamesList != null && !gamesList.isEmpty()) {
            return gamesList.stream().map(game -> {
                GamesType types = null;
                GamesImg gameImg = null;
                try {
                    types = gameTypeDao.getGameTypeByTypeId(game.getGametype_id());
                    gameImg = gameImgDao.getGameImgByGameId(game.getGameId());
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
                game.setGamesType(types);
                game.setGameImg(gameImg);
                return game;
            }).collect(Collectors.toList());
        }
        return gamesList;
    }
}


