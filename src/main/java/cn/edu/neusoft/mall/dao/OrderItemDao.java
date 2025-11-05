package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.mall.entity.OrderItem;

import java.util.List;

public interface OrderItemDao {
    List<OrderItem> selectList(String orderId);
    int insert(OrderItem orderItem);
}
