package me.zzyrdcwh.hltv.filter;

import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 模拟 nginx 反向代理部署环境。
 *
 * 生产环境中 nginx 的职责：
 *   1. /hltv/api/** → 去掉 /api 前缀 → 代理到后端 /hltv/**
 *   2. /hltv/team      → 提供静态文件 team.html
 *   3. /hltv/team/{id} → 提供静态文件 team-detail.html (SPA 路由)
 *
 * 本 Filter 在不部署 nginx 的情况下复现以上行为，便于本地开发测试。
 */
@Component
public class NginxSimulationFilter extends OncePerRequestFilter {

    @Override
    protected void doFilterInternal(HttpServletRequest request,
                                    HttpServletResponse response,
                                    FilterChain chain) throws ServletException, IOException {

        String contextPath = request.getContextPath();            // 例如 /hltv
        String uri = request.getRequestURI();                    // 例如 /hltv/api/team/list
        String path = uri.substring(contextPath.length());       // 例如 /api/team/list

        // ── 1. API 反向代理模拟 ──
        //    匹配 /api/ 前缀的请求，去掉 /api 后转发到真实的 Controller 路径
        if (path.startsWith("/api/")) {
            String targetPath = path.substring(4);               // /api/team/list → /team/list
            request.getRequestDispatcher(targetPath).forward(request, response);
            return;
        }

        // ── 2. SPA 路由模拟：/team → team.html ──
        if ("/team".equals(path)) {
            request.getRequestDispatcher("/team.html").forward(request, response);
            return;
        }

        // ── 3. SPA 路由模拟：/team/{id} → team-detail.html ──
        if (path.matches("/team/\\d+")) {
            request.getRequestDispatcher("/team-detail.html").forward(request, response);
            return;
        }

        // ── 4. SPA 路由模拟：/player → player.html ──
        if ("/player".equals(path)) {
            request.getRequestDispatcher("/player.html").forward(request, response);
            return;
        }

        // ── 5. SPA 路由模拟：/player/{id} → player-detail.html ──
        if (path.matches("/player/\\d+")) {
            request.getRequestDispatcher("/player-detail.html").forward(request, response);
            return;
        }

        // ── 6. SPA 路由模拟：/tournament → tournament.html ──
        if ("/tournament".equals(path)) {
            request.getRequestDispatcher("/tournament.html").forward(request, response);
            return;
        }

        // ── 7. SPA 路由模拟：/tournament/{id} → tournament-detail.html ──
        if (path.matches("/tournament/\\d+")) {
            request.getRequestDispatcher("/tournament-detail.html").forward(request, response);
            return;
        }

        // ── 8. /matches 已并入赛事模块，跳转赛事列表 ──
        if ("/matches".equals(path)) {
            request.getRequestDispatcher("/tournament.html").forward(request, response);
            return;
        }

        // ── 9. SPA 路由模拟：/matches/{id} → match-detail.html ──
        if (path.matches("/matches/\\d+")) {
            request.getRequestDispatcher("/match-detail.html").forward(request, response);
            return;
        }

        // ── 10. 登录 / 注册 / 用户审核 ──
        if ("/login".equals(path)) {
            request.getRequestDispatcher("/login.html").forward(request, response);
            return;
        }
        if ("/register".equals(path)) {
            request.getRequestDispatcher("/register.html").forward(request, response);
            return;
        }
        if ("/admin/users".equals(path)) {
            request.getRequestDispatcher("/user-admin.html").forward(request, response);
            return;
        }

        // 不匹配以上规则的请求（静态资源、首页等）直接放行
        chain.doFilter(request, response);
    }
}
