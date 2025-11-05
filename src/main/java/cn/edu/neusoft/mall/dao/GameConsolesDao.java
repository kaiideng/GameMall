package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.mall.entity.GameConsoles;

import java.util.List;

public interface GameConsolesDao {
    public GameConsoles getConsolesByid(String id) throws Exception;
    public List<GameConsoles> getConsolesList();
}
