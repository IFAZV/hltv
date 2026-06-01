package me.zzyrdcwh.hltv.vo;

import java.util.List;

/**
 * Major 赛事单阶段展示 VO
 */
public class TournamentMajorStageVO {

    private String stageName;
    private String stageLabel;
    private List<TournamentTeamEntryVO> teams;

    public TournamentMajorStageVO() {
    }

    public TournamentMajorStageVO(String stageName, String stageLabel, List<TournamentTeamEntryVO> teams) {
        this.stageName = stageName;
        this.stageLabel = stageLabel;
        this.teams = teams;
    }

    public String getStageName() {
        return stageName;
    }

    public void setStageName(String stageName) {
        this.stageName = stageName;
    }

    public String getStageLabel() {
        return stageLabel;
    }

    public void setStageLabel(String stageLabel) {
        this.stageLabel = stageLabel;
    }

    public List<TournamentTeamEntryVO> getTeams() {
        return teams;
    }

    public void setTeams(List<TournamentTeamEntryVO> teams) {
        this.teams = teams;
    }
}
