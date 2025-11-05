package cn.edu.neusoft.mall.service;

import cn.edu.neusoft.mall.entity.User;

import javax.servlet.http.HttpSession;

public interface UserService {
    public boolean existUser(String userName);
    public int register(User user);
    public User getUser(User user);
    public User getCurrentUser(HttpSession session);
}
