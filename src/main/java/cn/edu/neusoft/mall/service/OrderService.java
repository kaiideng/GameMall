package cn.edu.neusoft.mall.service;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.mall.entity.Order;

public interface OrderService {

    PageInfo<Order> pageOrderList(String userId, Integer pageNum);

    public Order submitOrder(Order order,String[] cartItems);
    public Order getOrder(String orderId) throws Exception;
    void updateOrderStatusToPaid(String orderId);
}
