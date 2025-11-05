package cn.edu.neusoft.mall.service.impl;

import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.utils.Constants;
import cn.edu.neusoft.framework.utils.MD5Util;
import cn.edu.neusoft.mall.dao.UserDao;
import cn.edu.neusoft.mall.dao.impl.UserDaoImpl;
import cn.edu.neusoft.mall.entity.User;
import cn.edu.neusoft.mall.service.UserService;

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.UUID;

public class UserServiceImpl implements UserService {
    UserDao userDao=new UserDaoImpl();
    @Override
    public boolean existUser(String userName) {
        User user=userDao.selectUserByName(userName);
        if(user!=null)
            return true;
        else
            return false;
    }


    @Override
    public int register(User user) {
        user.setId(UUID.randomUUID().toString());
        user.setCreateAt(new Date());
        String encryptedPassword = MD5Util.md5(user.getPassword());
        user.setPassword(encryptedPassword);
        user.setPasswordSecret(encryptedPassword);
        int i=userDao.insert(user);
        return i;
    }
    @Override
    public User getUser(User user){
        User userEntity=userDao.selectUserByName(user.getNumber());
        if(userEntity==null){
            throw new ServiceException("用户不存在");
        }else{
            String md5Password=MD5Util.md5(user.getPassword());
            if(!md5Password.equals(userEntity.getPasswordSecret())){
                throw new ServiceException("密码错误");
            }else{
                return userEntity;
            }
        }
    }
    @Override
    public User getCurrentUser(HttpSession session) {
        return (User)session.getAttribute(Constants.LOGIN_USER);
    }
}
