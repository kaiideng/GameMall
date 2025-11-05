package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.mall.entity.Heart;

import java.util.List;

public interface HeartDao {

    List<Heart> getHeartList(String userId);

    Heart selectByGameAndUser(String userId, String gameId);

    int insert(Heart heart);

    int deleteById(String id);

    Heart getById(String id);
}
