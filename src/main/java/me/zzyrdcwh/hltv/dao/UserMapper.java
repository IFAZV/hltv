package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface UserMapper {

    int insertUser(User user);

    User selectByUid(@Param("uid") int uid);

    User selectByUsername(@Param("username") String username);

    List<User> selectByAuditStatus(@Param("auditStatus") String auditStatus);

    List<User> selectAllUsers();

    int updateAuditStatus(@Param("uid") int uid,
                          @Param("auditStatus") String auditStatus,
                          @Param("role") String role);

    int deleteByUid(@Param("uid") int uid);
}
