package me.zzyrdcwh.hltv.service;

import me.zzyrdcwh.hltv.dao.UserMapper;
import me.zzyrdcwh.hltv.entity.User;
import me.zzyrdcwh.hltv.util.PasswordUtil;
import me.zzyrdcwh.hltv.vo.UserLoginRequest;
import me.zzyrdcwh.hltv.vo.UserRegisterRequest;
import me.zzyrdcwh.hltv.vo.UserVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import javax.servlet.http.HttpSession;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

@Service
public class UserService {

    public static final String SESSION_UID = "hltvUid";

    private static final Pattern USERNAME_PATTERN = Pattern.compile("^[a-zA-Z0-9_]{3,50}$");
    private static final DateTimeFormatter DT_FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");

    private static final Map<String, String> AUDIT_LABELS = new HashMap<String, String>();
    private static final Map<String, String> ROLE_LABELS = new HashMap<String, String>();

    static {
        AUDIT_LABELS.put(User.AUDIT_PENDING, "审核中");
        AUDIT_LABELS.put(User.AUDIT_APPROVED, "审核通过");
        AUDIT_LABELS.put(User.AUDIT_REJECTED, "审核拒绝");
        ROLE_LABELS.put(User.ROLE_SUPER_ADMIN, "超级管理员");
        ROLE_LABELS.put(User.ROLE_ADMIN, "普通管理员");
    }

    @Autowired
    private UserMapper userMapper;

    public String register(UserRegisterRequest req) {
        String err = validateRegister(req);
        if (err != null) {
            return err;
        }
        if (userMapper.selectByUsername(req.getUsername().trim()) != null) {
            return "用户名已存在";
        }
        String salt = PasswordUtil.newSalt();
        User user = new User();
        user.setUsername(req.getUsername().trim());
        user.setSalt(salt);
        user.setPasswordHash(PasswordUtil.hash(req.getPassword(), salt));
        user.setContact(trimToNull(req.getContact()));
        user.setApplicationText(req.getApplicationText().trim());
        user.setAuditStatus(User.AUDIT_PENDING);
        user.setRole(User.ROLE_ADMIN);
        userMapper.insertUser(user);
        return null;
    }

    public UserVO login(UserLoginRequest req, HttpSession session) {
        if (req == null || !StringUtils.hasText(req.getUsername()) || !StringUtils.hasText(req.getPassword())) {
            return null;
        }
        User user = userMapper.selectByUsername(req.getUsername().trim());
        if (user == null) {
            return null;
        }
        if (!User.AUDIT_APPROVED.equals(user.getAuditStatus())) {
            return null;
        }
        if (!PasswordUtil.matches(req.getPassword(), user.getSalt(), user.getPasswordHash())) {
            return null;
        }
        session.setAttribute(SESSION_UID, user.getUid());
        return toVo(user, true);
    }

    public void logout(HttpSession session) {
        if (session != null) {
            session.invalidate();
        }
    }

    public UserVO currentUser(HttpSession session) {
        User user = requireLoginUser(session);
        if (user == null) {
            return null;
        }
        return toVo(user, false);
    }

    public List<UserVO> listPending(HttpSession session) {
        if (!isSuperAdmin(session)) {
            return null;
        }
        return toVoList(userMapper.selectByAuditStatus(User.AUDIT_PENDING));
    }

    public List<UserVO> listAll(HttpSession session) {
        if (!isSuperAdmin(session)) {
            return null;
        }
        return toVoList(userMapper.selectAllUsers());
    }

    public String approve(int uid, HttpSession session) {
        if (!isSuperAdmin(session)) {
            return "需要超级管理员权限";
        }
        User target = userMapper.selectByUid(uid);
        if (target == null) {
            return "用户不存在";
        }
        if (!User.AUDIT_PENDING.equals(target.getAuditStatus())) {
            return "仅可审核「审核中」的申请";
        }
        if (User.ROLE_SUPER_ADMIN.equals(target.getRole())) {
            return "无法变更超级管理员";
        }
        userMapper.updateAuditStatus(uid, User.AUDIT_APPROVED, User.ROLE_ADMIN);
        return null;
    }

    public String reject(int uid, HttpSession session) {
        if (!isSuperAdmin(session)) {
            return "需要超级管理员权限";
        }
        User target = userMapper.selectByUid(uid);
        if (target == null) {
            return "用户不存在";
        }
        if (!User.AUDIT_PENDING.equals(target.getAuditStatus())) {
            return "仅可审核「审核中」的申请";
        }
        if (User.ROLE_SUPER_ADMIN.equals(target.getRole())) {
            return "无法变更超级管理员";
        }
        userMapper.updateAuditStatus(uid, User.AUDIT_REJECTED, User.ROLE_ADMIN);
        return null;
    }

    public String deleteUser(int uid, HttpSession session) {
        if (!isSuperAdmin(session)) {
            return "需要超级管理员权限";
        }
        User self = requireLoginUser(session);
        if (self != null && self.getUid() == uid) {
            return "不能删除当前登录账号";
        }
        User target = userMapper.selectByUid(uid);
        if (target == null) {
            return "用户不存在";
        }
        if (User.ROLE_SUPER_ADMIN.equals(target.getRole())) {
            return "不能删除超级管理员";
        }
        userMapper.deleteByUid(uid);
        return null;
    }

    public boolean isSuperAdmin(HttpSession session) {
        User user = requireLoginUser(session);
        return user != null
                && User.AUDIT_APPROVED.equals(user.getAuditStatus())
                && User.ROLE_SUPER_ADMIN.equals(user.getRole());
    }

    public boolean isApprovedAdmin(HttpSession session) {
        User user = requireLoginUser(session);
        return user != null && User.AUDIT_APPROVED.equals(user.getAuditStatus());
    }

    private User requireLoginUser(HttpSession session) {
        if (session == null) {
            return null;
        }
        Object raw = session.getAttribute(SESSION_UID);
        if (!(raw instanceof Number)) {
            return null;
        }
        return userMapper.selectByUid(((Number) raw).intValue());
    }

    private String validateRegister(UserRegisterRequest req) {
        if (req == null) {
            return "请求不能为空";
        }
        if (!StringUtils.hasText(req.getUsername()) || !USERNAME_PATTERN.matcher(req.getUsername().trim()).matches()) {
            return "用户名须为 3-50 位字母、数字或下划线";
        }
        if (!StringUtils.hasText(req.getPassword()) || req.getPassword().length() < 6) {
            return "密码至少 6 位";
        }
        if (!StringUtils.hasText(req.getApplicationText()) || req.getApplicationText().trim().length() < 10) {
            return "申请说明至少 10 个字";
        }
        if (req.getApplicationText().trim().length() > 1000) {
            return "申请说明不超过 1000 字";
        }
        return null;
    }

    private List<UserVO> toVoList(List<User> users) {
        List<UserVO> list = new ArrayList<UserVO>();
        if (users == null) {
            return list;
        }
        for (User user : users) {
            list.add(toVo(user, false));
        }
        return list;
    }

    private UserVO toVo(User user, boolean hideApplicationForSelf) {
        UserVO vo = new UserVO();
        vo.setUid(user.getUid());
        vo.setUsername(user.getUsername());
        vo.setContact(user.getContact());
        if (!hideApplicationForSelf) {
            vo.setApplicationText(user.getApplicationText());
        }
        vo.setAuditStatus(user.getAuditStatus());
        vo.setAuditStatusLabel(AUDIT_LABELS.get(user.getAuditStatus()));
        vo.setRole(user.getRole());
        vo.setRoleLabel(ROLE_LABELS.get(user.getRole()));
        if (user.getCreatedAt() != null) {
            vo.setCreatedAt(user.getCreatedAt().format(DT_FMT));
        }
        return vo;
    }

    private String trimToNull(String value) {
        if (!StringUtils.hasText(value)) {
            return null;
        }
        return value.trim();
    }
}
