package cn.edu.neusoft.mall.service;

import cn.edu.neusoft.mall.entity.Heart;

import java.util.List;

public interface HeartService {
    List<Heart> listAllGameHeart(String userId);

    int addToGameHeart(Heart heart);

    Heart getGameHeartId(String id) throws Exception;

    int deleteHeart(String id);
}
