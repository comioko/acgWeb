package com.acg.controller;

import com.acg.common.Result;
import com.acg.dto.LoginDTO;
import com.acg.dto.RegisterDTO;
import com.acg.dto.UserUpdateDTO;
import com.acg.security.UserContext;
import com.acg.service.UserService;
import com.acg.vo.LoginVO;
import com.acg.vo.UserVO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Tag(name = "用户接口")
@RestController
@RequestMapping("/user")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    @Operation(summary = "用户注册")
    @PostMapping("/register")
    public Result<UserVO> register(@Valid @RequestBody RegisterDTO dto) {
        return Result.success("注册成功", userService.register(dto));
    }

    @Operation(summary = "用户登录")
    @PostMapping("/login")
    public Result<LoginVO> login(@Valid @RequestBody LoginDTO dto) {
        return Result.success("登录成功", userService.login(dto));
    }

    @Operation(summary = "获取当前用户信息")
    @GetMapping("/info")
    public Result<UserVO> info() {
        return Result.success(userService.getById(UserContext.getUserId()));
    }

    @Operation(summary = "更新当前用户信息")
    @PutMapping("/info")
    public Result<UserVO> update(@Valid @RequestBody UserUpdateDTO dto) {
        return Result.success("更新成功", userService.update(UserContext.getUserId(), dto));
    }
}
