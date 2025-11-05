package cn.edu.neusoft.mall.service.impl;

import cn.edu.neusoft.mall.dao.ConsolesImgDao;
import cn.edu.neusoft.mall.dao.GameConsolesDao;
import cn.edu.neusoft.mall.dao.impl.ConsolesImgDaoImpl;
import cn.edu.neusoft.mall.dao.impl.GameConsolesDaoImpl;
import cn.edu.neusoft.mall.entity.*;
import cn.edu.neusoft.mall.service.GameConsolesService;

import java.util.List;
import java.util.stream.Collectors;

public class GameConsolesServiceImpl implements GameConsolesService {
    GameConsolesDao gameConsolesDao=new GameConsolesDaoImpl();;
    ConsolesImgDao consolesImgDao=new ConsolesImgDaoImpl();
    @Override
    public List<GameConsoles> listAllGameConsoles() {
        List<GameConsoles> consolesList = gameConsolesDao.getConsolesList();
        if (consolesList != null && !consolesList.isEmpty()) {
            return consolesList.stream().map(game -> {
                ConsolesImg consolesImg = null;
                try {
                    consolesImg = consolesImgDao.getConsolesImgById(game.getConsolesId());
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
                game.setConsolesImg(consolesImg);
                return game;
            }).collect(Collectors.toList());
        }
        return consolesList;
    }
    @Override
    public GameConsoles searchConsolesListByConsolesId(String ConsolesId) throws Exception {
        GameConsoles consoles =gameConsolesDao.getConsolesByid(ConsolesId);
        consoles.setConsolesImg(consolesImgDao.getConsolesImgById(consoles.getConsolesId()));
        return consoles;
    }}