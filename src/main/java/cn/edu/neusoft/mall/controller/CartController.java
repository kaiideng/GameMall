package cn.edu.neusoft.mall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.mall.entity.GameCart;
import cn.edu.neusoft.mall.entity.Heart;
import cn.edu.neusoft.mall.entity.User;
import cn.edu.neusoft.mall.service.CartService;
import cn.edu.neusoft.mall.service.HeartService;
import cn.edu.neusoft.mall.service.UserService;
import cn.edu.neusoft.mall.service.impl.CartServiceImpl;
import cn.edu.neusoft.mall.service.impl.HeartServiceImpl;
import cn.edu.neusoft.mall.service.impl.UserServiceImpl;

import javax.servlet.http.HttpSession;
import java.util.Arrays;
import java.util.List;

@Controller
public class CartController {
    UserService userService=new UserServiceImpl();
    CartService cartService=new CartServiceImpl();
    HeartService heartService=new HeartServiceImpl();

    @RequestMapping("/myCart")
    public ModelAndView getCartList(HttpSession session)
    {
        ModelAndView mv=new ModelAndView("my-cart");
        User user = userService.getCurrentUser(session);
        //查看购物车前，必须先登录
        if(user == null)
        {
            throw new ServiceException("请先登录，再查看购物车");
        }
        List<GameCart> CartList = cartService.listAllGameCart(user.getId());
        mv.addObject("CartList", CartList);
        return mv;
    }
    @RequestMapping("/addCart")
    public ModelAndView addCart(@RequestParam(name = "addCartGameId") String addCartGameId, HttpSession session) {
        ModelAndView mv = new ModelAndView("my-cart");
        User user = userService.getCurrentUser(session);
        if (user == null) {
            throw new RuntimeException("请先登录，再查看购物车");
        }
        GameCart cart=new GameCart();
        cart.setUserId(user.getId());
        cart.setGameId(addCartGameId);
        System.out.println("addCartGameId:"+addCartGameId);
        cart.setGameCount(1);
        int i=cartService.addToGameCart(cart);
        return mv;
    }
    @RequestMapping("/addConsolesCart")
    public ModelAndView addConsolesCart(@RequestParam(name = "addCartConsolesId") String addCartConsolesId, HttpSession session) {
        ModelAndView mv = new ModelAndView("gameDetail");
        User user = userService.getCurrentUser(session);
        if (user == null) {
            throw new RuntimeException("请先登录，再查看购物车");
        }
        GameCart cart=new GameCart();
        cart.setUserId(user.getId());
        cart.setGameId(addCartConsolesId);
        System.out.println("addCartGameId:"+addCartConsolesId);
        cart.setGameCount(1);
        int i=cartService.addToConsolesCart(cart);
        return mv;
    }
    @RequestMapping("/deleteCart")
    public String deleteCartItem(@RequestParam(name="removeId") String cartItemId, HttpSession session) {
        cartService.deleteGameCart(cartItemId);
        return "redirect:/GameMall/myCart.action";
    }
    @RequestMapping("/updateCart")
    public String updateCartItem(@RequestParam(name="cartId") String cartId,
                                 @RequestParam(name="count") int newCount,
                                 HttpSession session) throws Exception {
        GameCart cart = cartService.getGameCartId(cartId);

        if (cart != null) {
            if (newCount <= 0) {
                cartService.deleteGameCart(cartId);
            } else {
                // 更新数量
                cart.setGameCount(newCount);
                cartService.updateGameCart(cart);
            }
        }
        return "redirect:/GameMall/myCart.action";
    }

    @RequestMapping("/myHeart")
    public ModelAndView getHeartList(HttpSession session)
    {
        ModelAndView mv=new ModelAndView("my-heart");
        User user = userService.getCurrentUser(session);
        if(user == null)
        {
            throw new ServiceException("请先登录，再查看心愿单");
        }
        List<Heart> HeartList = heartService.listAllGameHeart(user.getId());
        mv.addObject("HeartList", HeartList);
        return mv;
    }

    @RequestMapping("/addHeart")
    public ModelAndView addHeart(@RequestParam(name = "addHeartGameId") String addHeartGameId, HttpSession session) {
        ModelAndView mv = new ModelAndView("gameDetail");
        User user = userService.getCurrentUser(session);
        if (user == null) {
            throw new RuntimeException("请先登录，再查看心愿单");
        }
        Heart heart=new Heart();
        heart.setUserId(user.getId());
        heart.setGameId(addHeartGameId);
        int i=heartService.addToGameHeart(heart);
        return mv;
    }
    @RequestMapping("/deleteHeart")
    public String deleteHeartItem(@RequestParam(name="removeId") String heartItemId, HttpSession session) {
        heartService.deleteHeart(heartItemId);
        return "redirect:/GameMall/myHeart.action";
    }
    @RequestMapping("/addCartMultiple")
    public String addCartMultiple(@RequestParam(name = "cartItems") String[] cartItemIds, HttpSession session) throws Exception {
        User user = userService.getCurrentUser(session);
        if (user == null) {
            throw new RuntimeException("请先登录");
        }

        if (cartItemIds == null || cartItemIds.length == 0) {
            System.out.println("没有选中任何心愿单项");
            return "redirect:/GameMall/myHeart.action";
        }

        for (String itemId : cartItemIds) {
            Heart heart = heartService.getGameHeartId(itemId);
            if (heart != null) {
                GameCart cart = new GameCart();
                cart.setUserId(user.getId());
                cart.setGameId(heart.getGameId());
                cartService.addToGameCart(cart);
                heartService.deleteHeart(itemId);
            }
        }

        return "redirect:/GameMall/myCart.action";
    }


}
