package me.zzyrdcwh.hltv.vo;

import java.util.List;

/**
 * Major 赛事三阶段结构 VO
 */
public class TournamentMajorVO {

    private int tournamentId;
    private String tournamentName;
    private String type;
    private List<TournamentMajorStageVO> stages;

    public TournamentMajorVO() {
    }

    public TournamentMajorVO(int tournamentId, String tournamentName, String type, List<TournamentMajorStageVO> stages) {
        this.tournamentId = tournamentId;
        this.tournamentName = tournamentName;
        this.type = type;
        this.stages = stages;
    }

    public int getTournamentId() {
        return tournamentId;
    }

    public void setTournamentId(int tournamentId) {
        this.tournamentId = tournamentId;
    }

    public String getTournamentName() {
        return tournamentName;
    }

    public void setTournamentName(String tournamentName) {
        this.tournamentName = tournamentName;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public List<TournamentMajorStageVO> getStages() {
        return stages;
    }

    public void setStages(List<TournamentMajorStageVO> stages) {
        this.stages = stages;
    }
}
