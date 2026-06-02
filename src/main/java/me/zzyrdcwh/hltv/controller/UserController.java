package me.zzyrdcwh.hltv.controller;

import me.zzyrdcwh.hltv.result.Result;
import me.zzyrdcwh.hltv.service.UserService;
import me.zzyrdcwh.hltv.vo.UserLoginRequest;
import me.zzyrdcwh.hltv.vo.UserRegisterRequest;
import me.zzyrdcwh.hltv.vo.UserVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;
import java.util.List;

@RestController
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    @PostMapping("/register")
    public Result<Void> register(@RequestBody UserRegisterRequest request) {
        String err = userService.register(request);
        if (err != null) {
            return Result.fail(err);
        }
        return Result.success();
    }

    @PostMapping("/login")
    public Result<UserVO> login(@RequestBody UserLoginRequest request, HttpSession session) {
        UserVO user = userService.login(request, session);
        if (user == null) {
            return Result.fail("用户名或密码错误，或账号尚未审核通过");
        }
        return Result.success(user);
    }

    @PostMapping("/logout")
    public Result<Void> logout(HttpSession session) {
        userService.logout(session);
        return Result.success();
    }

    @GetMapping("/me")
    public Result<UserVO> me(HttpSession session) {
        UserVO user = userService.currentUser(session);
        if (user == null) {
            return Result.fail("未登录");
        }
        return Result.success(user);
    }

    @GetMapping("/pending")
    public Result<List<UserVO>> pending(HttpSession session) {
        List<UserVO> list = userService.listPending(session);
        if (list == null) {
            return Result.fail("需要超级管理员权限");
        }
        return Result.success(list);
    }

    @GetMapping("/list")
    public Result<List<UserVO>> list(HttpSession session) {
        List<UserVO> list = userService.listAll(session);
        if (list == null) {
            return Result.fail("需要超级管理员权限");
        }
        return Result.success(list);
    }

    @PostMapping("/{uid}/approve")
    public Result<Void> approve(@PathVariable int uid, HttpSession session) {
        String err = userService.approve(uid, session);
        if (err != null) {
            return Result.fail(err);
        }
        return Result.success();
    }

    @PostMapping("/{uid}/reject")
    public Result<Void> reject(@PathVariable int uid, HttpSession session) {
        String err = userService.reject(uid, session);
        if (err != null) {
            return Result.fail(err);
        }
        return Result.success();
    }

    @DeleteMapping("/{uid}")
    public Result<Void> delete(@PathVariable int uid, HttpSession session) {
        String err = userService.deleteUser(uid, session);
        if (err != null) {
            return Result.fail(err);
        }
        return Result.success();
    }
}
