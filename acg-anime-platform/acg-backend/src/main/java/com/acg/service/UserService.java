package com.acg.service;

import com.acg.dto.LoginDTO;
import com.acg.dto.RegisterDTO;
import com.acg.dto.UserUpdateDTO;
import com.acg.vo.LoginVO;
import com.acg.vo.UserVO;

public interface UserService {

    UserVO register(RegisterDTO dto);

    LoginVO login(LoginDTO dto);

    UserVO getById(Long userId);

    UserVO update(Long userId, UserUpdateDTO dto);
}
