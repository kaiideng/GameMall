package cn.edu.neusoft.mall.service.impl;

import cn.edu.neusoft.framework.db.PageInfo;

import cn.edu.neusoft.mall.dao.GameCartDao;
import cn.edu.neusoft.mall.dao.GamesInfoDao;
import cn.edu.neusoft.mall.dao.OrderDao;
import cn.edu.neusoft.mall.dao.OrderItemDao;
import cn.edu.neusoft.mall.dao.impl.GameCartDaoImpl;
import cn.edu.neusoft.mall.dao.impl.GamesInfoDaoImpl;
import cn.edu.neusoft.mall.dao.impl.OrderDaoImpl;
import cn.edu.neusoft.mall.dao.impl.OrderItemDaoImpl;
import cn.edu.neusoft.mall.entity.GameCart;
import cn.edu.neusoft.mall.entity.Order;
import cn.edu.neusoft.mall.entity.OrderItem;
import cn.edu.neusoft.mall.service.GameInfoService;
import cn.edu.neusoft.mall.service.OrderService;


import java.util.Date;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

public class OrderServiceImpl implements OrderService {
    OrderDao orderDao=new OrderDaoImpl();
    OrderItemDao orderItemDao=new OrderItemDaoImpl();
    GamesInfoDao gamesInfoDao=new GamesInfoDaoImpl();
    GameInfoService gamesInfoService=new GameInfoServiceImpl();
    GameCartDao cartDao=new GameCartDaoImpl();
    @Override
    public PageInfo<Order> pageOrderList(String userId, Integer pageNum) {
        PageInfo<Order> orderPage = orderDao.selectList(userId, pageNum);
        if (orderPage.getList().size() > 0) {
            List<Order> newOrders = orderPage.getList().stream().map(order -> {
                List<OrderItem> orderItems = orderItemDao.selectList(order.getId());
                List<OrderItem> newOrderItems = orderItems.stream().map(orderItem -> {
                    try {
                        orderItem.setGamesInfo(gamesInfoDao.searchInfoByGamesId(orderItem.getGameId()));
                        orderItem.setGamesInfo(gamesInfoService.searchGamesListByGameId(orderItem.getGameId()));
                    } catch (Exception e) {
                        throw new RuntimeException(e);
                    }
                    return orderItem;
                }).collect(Collectors.toList());
                order.setOrderItemList(newOrderItems);
                return order;
            }).collect(Collectors.toList());
            orderPage.setList(newOrders);
        }
        return orderPage;
    }

    @Override
    public Order submitOrder(Order order, String[] cartItems) {
        order.setId(UUID.randomUUID().toString());
        order.setCreateAt(new Date());
        order.setState(0);
        orderDao.insert(order);
        if(cartItems != null){
            for(String cartItemId : cartItems){
                GameCart cartItem=cartDao.getById(cartItemId);
                if(cartItem != null){
                    OrderItem orderItem=new OrderItem();
                    orderItem.setId(UUID.randomUUID().toString());
                    orderItem.setOrderId(order.getId());
                    orderItem.setGameId(cartItem.getGameId());
                    orderItem.setCount(cartItem.getGameCount());
                    orderItemDao.insert(orderItem);
                }
                cartDao.deleteById(cartItemId);
            }
        }
        return order;
    }

    @Override
    public Order getOrder(String orderId) throws Exception {
        Order order = orderDao.selectByPrimaryKey(orderId);
        List<OrderItem> orderItems = orderItemDao.selectList(orderId).stream().map(orderItem -> {
            try {
                orderItem.setGamesInfo(gamesInfoService.searchGamesListByGameId(orderItem.getGameId()));
            } catch (Exception e) {
                throw new RuntimeException(e);
            }
            return orderItem;
        }).collect(Collectors.toList());
        order.setOrderItemList(orderItems);
        return order;
    }
    @Override
    public void updateOrderStatusToPaid(String orderId) {
        orderDao.updateOrderStatus(orderId, 1); // 假设 1 表示“已支付”状态码
    }
}
