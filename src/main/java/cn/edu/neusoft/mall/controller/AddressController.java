package cn.edu.neusoft.mall.controller;

import cn.edu.neusoft.framework.annotations.Controller;
import cn.edu.neusoft.framework.annotations.RequestMapping;
import cn.edu.neusoft.framework.annotations.RequestParam;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.model.ModelAndView;
import cn.edu.neusoft.mall.entity.Address;
import cn.edu.neusoft.mall.entity.User;
import cn.edu.neusoft.mall.service.AddressService;
import cn.edu.neusoft.mall.service.UserService;
import cn.edu.neusoft.mall.service.impl.AddressServiceImpl;
import cn.edu.neusoft.mall.service.impl.UserServiceImpl;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/address")
public class AddressController {
    UserService userService=new UserServiceImpl();
    AddressService addressService=new AddressServiceImpl();
    @RequestMapping("/getAddressList")
    public ModelAndView getAddressList(HttpSession session, @RequestParam(name = "page", defaultValue = "1") Integer page)
    {
        ModelAndView modelAndView = new ModelAndView("/address/addressList");
        User userInfo = userService.getCurrentUser(session);
        if (userInfo != null) {
            PageInfo<Address> addressList = addressService.getAddressList(page, userInfo.getId());
            modelAndView.addObject("addressList", addressList);
        }
        return modelAndView;
    }

    @RequestMapping("/addAddress")
    public String putAddress(Address address, HttpSession session) {
        User userInfo= userService.getCurrentUser(session);
        if (userInfo != null) {
            address.setUserId(userInfo.getId());
            String id = address.getId();
            addressService.insertAddress(address);
        }
        return "redirect:getAddressList.action";
    }
    @RequestMapping("/editorAddress")
    public String editorAddress(Address address, HttpSession session) {
        User userInfo= userService.getCurrentUser(session);
        if (userInfo != null) {
            address.setUserId(userInfo.getId());
            String id = address.getId();
            addressService.updateAddress(address);
        }
        return "redirect:getAddressList.action";
    }

    @RequestMapping("/deleteAddress")
    public String deleteAddress(Address address, HttpSession session) {
        User userInfo= userService.getCurrentUser(session);
        if(userInfo != null) {
            address.setUserId(userInfo.getId());
            String id = address.getId();
            addressService.deleteAddress(id);
        }
        return "redirect:getAddressList.action";
    }

}
