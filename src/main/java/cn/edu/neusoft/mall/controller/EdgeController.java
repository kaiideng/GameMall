package cn.edu.neusoft.mall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.enums.RequestMethod;
import cn.edu.neusoft.framework.exception.ServiceException;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.framework.utils.Constants;
import cn.edu.neusoft.mall.entity.User;
import cn.edu.neusoft.mall.service.UserService;
import cn.edu.neusoft.mall.service.impl.UserServiceImpl;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/edge")
public class EdgeController {

    @RequestMapping("/register")
    public String register(){
        return"edge/register";
    }
    UserService userService=new UserServiceImpl();
    @RequestMapping("/registerComplete")
    public ModelAndView registerComplete(User user){

        ModelAndView mv=new ModelAndView("edge/register");
        if(userService.existUser(user.getNumber())){
            throw new ServiceException("用户账号已存在,请重新输入!");
        }
        if(!user.getPassword().equals(user.getPasswordConfirm())){
            throw new ServiceException("两次密码不一致,请重新输入!");
        }
        String avatar = user.getAvatar();
        if (avatar == null ) {
            user.setAvatar("default-avatar.png");
        }
        int i=userService.register(user);

        if(i==1){
            ModelAndView modelAndView=new ModelAndView("edge/register-complete");
            return modelAndView;
        }
        return mv;
    }

    @RequestMapping(value="/login",methods=RequestMethod.GET)
    public String login(){
        return "edge/login";
    }
    @RequestMapping(value="/login",methods= RequestMethod.POST)
    public String login(User user, HttpSession session){
        User userInfo=userService.getUser(user);
        if(userInfo!=null){
            session.setAttribute(Constants.LOGIN_USER,userInfo);
            return "redirect:../index.action";
        }else{
            return "redirect:../login.action";
        }
    }

    @RequestMapping(value = "/logout",methods=RequestMethod.GET)
    public String logout(User user,HttpSession session){
        session.invalidate();
        return "redirect:../index.action";
    }


}