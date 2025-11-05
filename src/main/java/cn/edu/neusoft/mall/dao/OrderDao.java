package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.mall.entity.Order;

public interface OrderDao {
    PageInfo<Order> selectList(String userId, Integer page);
    int insert(Order order);
    Order selectByPrimaryKey(String id) throws Exception;
    int updateById(Order row);
    int updateOrderStatus(String orderId, int status);
}

