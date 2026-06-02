package me.zzyrdcwh.hltv.controller;

import me.zzyrdcwh.hltv.result.Result;
import me.zzyrdcwh.hltv.service.PlayerService;
import me.zzyrdcwh.hltv.vo.PlayerDetailVO;
import me.zzyrdcwh.hltv.vo.PlayerMapStatVO;
import me.zzyrdcwh.hltv.vo.PlayerRatingCompareVO;
import me.zzyrdcwh.hltv.vo.PlayerVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/player")
public class PlayerController {

    @Autowired
    private PlayerService playerService;

    /**
     * 获取全部选手列表（按 Rating 降序，含排名）
     */
    @GetMapping("/list")
    public Result<List<PlayerVO>> list() {
        List<PlayerVO> players = playerService.getAllPlayers();
        return Result.success(players);
    }

    /**
     * 选手近期小局表现
     */
    @GetMapping("/{pid}/recent-maps")
    public Result<List<PlayerMapStatVO>> recentMaps(@PathVariable int pid) {
        if (!playerService.exists(pid)) {
            return Result.fail("选手不存在");
        }
        return Result.success(playerService.getRecentMaps(pid));
    }

    /**
     * 选手 Rating 与战队均值对比
     */
    @GetMapping("/{pid}/rating-compare")
    public Result<PlayerRatingCompareVO> ratingCompare(@PathVariable int pid) {
        if (!playerService.exists(pid)) {
            return Result.fail("选手不存在");
        }
        return Result.success(playerService.getRatingCompare(pid));
    }

    /**
     * 根据选手 ID 获取详情（基础信息）
     */
    @GetMapping("/{pid}")
    public Result<PlayerDetailVO> detail(@PathVariable int pid) {
        PlayerDetailVO player = playerService.getPlayerById(pid);
        if (player == null) {
            return Result.fail("选手不存在");
        }
        return Result.success(player);
    }
}
