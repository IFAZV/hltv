package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.entity.TournamentTeam;

/**
 * 赛事参赛队伍展示 VO
 */
public class TournamentTeamEntryVO {

    private int tid;
    private String tname;
    private String logoUrl;
    private int status;
    private String placement;
    private String entryStage;

    public TournamentTeamEntryVO() {
    }

    public TournamentTeamEntryVO(TournamentTeam entry, Team team) {
        this.tid = entry.getTid();
        this.status = entry.getStatus();
        this.placement = entry.getPlacement();
        this.entryStage = entry.getEntryStage();
        if (team != null) {
            this.tname = team.getTname();
            this.logoUrl = team.getLogoUrl();
        }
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

    public String getLogoUrl() {
        return logoUrl;
    }

    public void setLogoUrl(String logoUrl) {
        this.logoUrl = logoUrl;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public String getPlacement() {
        return placement;
    }

    public void setPlacement(String placement) {
        this.placement = placement;
    }

    public String getEntryStage() {
        return entryStage;
    }

    public void setEntryStage(String entryStage) {
        this.entryStage = entryStage;
    }
}
