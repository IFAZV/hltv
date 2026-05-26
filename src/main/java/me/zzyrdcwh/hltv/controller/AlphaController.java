package me.zzyrdcwh.hltv.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
@RequestMapping("/test")
public class AlphaController {

    @RequestMapping("/team")
    @ResponseBody
    public String sayHello(){
        return "hello";
    }

}
