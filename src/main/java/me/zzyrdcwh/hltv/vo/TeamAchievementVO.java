package me.zzyrdcwh.hltv.vo;

import java.time.LocalDate;

/**
 * 战队赛事荣誉 VO
 */
public class TeamAchievementVO {

    private int tournamentId;
    private String tournamentName;
    private String placement;
    private String placementLabel;
    private LocalDate startTime;
    private LocalDate endTime;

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

    public String getPlacement() {
        return placement;
    }

    public void setPlacement(String placement) {
        this.placement = placement;
    }

    public String getPlacementLabel() {
        return placementLabel;
    }

    public void setPlacementLabel(String placementLabel) {
        this.placementLabel = placementLabel;
    }

    public LocalDate getStartTime() {
        return startTime;
    }

    public void setStartTime(LocalDate startTime) {
        this.startTime = startTime;
    }

    public LocalDate getEndTime() {
        return endTime;
    }

    public void setEndTime(LocalDate endTime) {
        this.endTime = endTime;
    }
}
