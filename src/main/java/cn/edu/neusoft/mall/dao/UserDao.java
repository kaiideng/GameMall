package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.mall.entity.User;

public interface UserDao {
    public User selectUserByName(String userName);
    public int insert(User row);
}
