package cn.edu.neusoft.mall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.enums.RequestMethod;
import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.mall.entity.Address;
import cn.edu.neusoft.mall.entity.GameCart;
import cn.edu.neusoft.mall.entity.Order;
import cn.edu.neusoft.mall.entity.User;
import cn.edu.neusoft.mall.service.*;
import cn.edu.neusoft.mall.service.impl.*;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

@Controller
public class OrderController {
    UserService userService = new UserServiceImpl();
    OrderService orderService = new OrderServiceImpl();
    CartService cartService = new CartServiceImpl();
    AddressService addressService = new AddressServiceImpl();
    GameInfoService gamesInfoService=new GameInfoServiceImpl();

    @RequestMapping(value = "/my-order")
    public ModelAndView mallMyOrder(@RequestParam(defaultValue = "1", name = "page") Integer page, HttpSession session) {
        User user = userService.getCurrentUser(session);
        //查看购物车前，必须先登录
        if (user == null) {
            throw new ServiceException("请先登录，再查看订单");
        }

        String userId = user.getId();
        ModelAndView mv = new ModelAndView("my-order");
        PageInfo<Order> orderPageInfo = orderService.pageOrderList(userId, page);
        System.out.println(orderPageInfo);
        mv.addObject("orderPage", orderPageInfo);
        return mv;
    }

    @RequestMapping(value = "/order-detail")
    public ModelAndView orderDetail(@RequestParam(name = "orderId") String orderId) throws Exception {
        ModelAndView mv = new ModelAndView("order-detail");
        mv.addObject("order", orderService.getOrder(orderId));
        System.out.println(orderService.getOrder(orderId));
        return mv;
    }

    @RequestMapping(value = "/order-confirm")
    public ModelAndView mallOrderConfirm(
            @RequestParam(name = "cartItems") String[] cartItems,
            @RequestParam(name = "gameId") String gameId,
            HttpSession session) throws Exception {

        ModelAndView mv = new ModelAndView("order-confirm");
        List<GameCart> cartItemList = new ArrayList<>();

        // 处理购物车商品列表
        if (cartItems != null && cartItems.length > 0) {
            for (String cartItemId : cartItems) {
                GameCart cartItem = cartService.getGameCartId(cartItemId);
                if (cartItem != null) {
                    cartItemList.add(cartItem);
                }
            }
        }

        if (cartItemList.isEmpty()) {
            throw new ServiceException("没有可结算的商品");
        }

        // 计算总数量和总价
        AtomicInteger goodsCount = new AtomicInteger();
        AtomicReference<Double> totalPrice = new AtomicReference<>(0.0);

        cartItemList.forEach(cartItem -> {
            goodsCount.addAndGet(cartItem.getGameCount());
            Double currentPrice = Double.valueOf(cartItem.getGameInfo().getPrice());
            totalPrice.updateAndGet(v -> v + currentPrice);
        });

        // 获取用户地址信息
        User userInfo = userService.getCurrentUser(session);
        List<Address> addressList = addressService.getAddressListById(userInfo.getId());

        // 传递数据到视图
        mv.addObject("cartItemList", cartItemList);
        mv.addObject("cartItems", cartItems); // 原始参数保留用于提交订单
        mv.addObject("goodsCount", goodsCount);
        mv.addObject("totalPrice", totalPrice);
        mv.addObject("addressList", addressList);

        return mv;
    }

    @RequestMapping(value = "/submitOrder", methods = {RequestMethod.POST})
    public ModelAndView submitOrder(Order order, @RequestParam(name = "cartItems") String[] cartItems) {
        if (order != null) {
            order = orderService.submitOrder(order, cartItems);
            ModelAndView mv = new ModelAndView("order-pay");
            mv.addObject("order", order);
            return mv;
        } else {
            throw new ServiceException("请先选择商品");
        }
    }

  @RequestMapping("/payComplete")
public String payComplete(@RequestParam(name = "orderId") String orderId, HttpSession session) {
    // 调用服务层更新订单状态为“已支付”
    orderService.updateOrderStatusToPaid(orderId);

    return "redirect:order-detail.action?orderId=" + orderId;
}

}