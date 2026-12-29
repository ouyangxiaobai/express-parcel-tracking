package com.yuanlrc.base.controller.home;

import com.yuanlrc.base.bean.Result;
import com.yuanlrc.base.entity.admin.User;
import com.yuanlrc.base.service.admin.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

/**
 * @info : 前台地图搜索控制层
 * @author: wangzihan
 * @date : 2021/1/26 13:22
 */
@Controller
@RequestMapping("/home/map")
public class HomeMapController {

    @Autowired
    private UserService userService;


    /**
     * 跳转到个人中心首页
     * @return
     */
    @RequestMapping("/index")
    public String index(Model model){
        model.addAttribute("index",5);
    return "home/map";
    }


    /**
     * 根据省市区查询
     * @param address
     * @return
     */
    @RequestMapping("/query")
    @ResponseBody
    public Result<List<User>> query(@RequestParam("address") String address){
        List<User> userList = userService.findByUserTypeAndAddress(address);
        return Result.success(userList);
    }


}
