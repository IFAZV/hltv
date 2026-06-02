package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Team;

import java.util.ArrayList;
import java.util.List;

/**
 * 战队详情展示 VO
 */
public class TeamDetailVO {

    private int tid;
    private String tname;
    private int point;
    private String logoUrl;
    private int rank;
    private TeamStatsVO stats;
    private List<TeamMapStatVO> maps;
    private List<TeamAchievementVO> achievements;

    public TeamDetailVO() {
        this.maps = new ArrayList<>();
        this.achievements = new ArrayList<>();
    }

    public TeamDetailVO(Team team) {
        this();
        this.tid = team.getTid();
        this.tname = team.getTname();
        this.point = team.getPoint();
        this.logoUrl = team.getLogoUrl();
    }

    public int getTid() {
        return tid;
    }

    public void setTid(int tid) {
        this.tid = tid;
    }

    public String getTname() {
        return tname;
    }

    public void setTname(String tname) {
        this.tname = tname;
    }

    public int getPoint() {
        return point;
    }

    public void setPoint(int point) {
        this.point = point;
    }

    public String getLogoUrl() {
        return logoUrl;
    }

    public void setLogoUrl(String logoUrl) {
        this.logoUrl = logoUrl;
    }

    public int getRank() {
        return rank;
    }

    public void setRank(int rank) {
        this.rank = rank;
    }

    public TeamStatsVO getStats() {
        return stats;
    }

    public void setStats(TeamStatsVO stats) {
        this.stats = stats;
    }

    public List<TeamMapStatVO> getMaps() {
        return maps;
    }

    public void setMaps(List<TeamMapStatVO> maps) {
        this.maps = maps;
    }

    public List<TeamAchievementVO> getAchievements() {
        return achievements;
    }

    public void setAchievements(List<TeamAchievementVO> achievements) {
        this.achievements = achievements;
    }
}
