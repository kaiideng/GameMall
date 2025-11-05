package cn.edu.neusoft.mall.service;

import cn.edu.neusoft.mall.entity.GameConsoles;

import java.util.List;

public interface GameConsolesService {
    public List<GameConsoles> listAllGameConsoles();
    public GameConsoles searchConsolesListByConsolesId(String ConsolesId) throws Exception;
}
