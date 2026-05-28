package me.zzyrdcwh.hltv.controller;

import me.zzyrdcwh.hltv.result.Result;
import me.zzyrdcwh.hltv.service.PlayerService;
import me.zzyrdcwh.hltv.vo.PlayerVO;
import org.springframework.beans.factory.annotation.Autowired;
import me.zzyrdcwh.hltv.vo.PlayerDetailVO;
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
     * 根据选手 ID 获取详情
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
