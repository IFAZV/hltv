package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Tournament;

import java.time.LocalDate;
import java.util.List;

/**
 * 赛事详情展示 VO
 */
public class TournamentDetailVO {

    private int tournamentId;
    private String tournamentName;
    private LocalDate startTime;
    private LocalDate endTime;
    private int teamNum;
    private String location;
    private String series;
    private String type;
    private int status;
    private String photoUrl;
    private List<TournamentTeamEntryVO> teams;

    public TournamentDetailVO() {
    }

    public TournamentDetailVO(Tournament tournament, List<TournamentTeamEntryVO> teams) {
        this.tournamentId = tournament.getTournamentId();
        this.tournamentName = tournament.getTournamentName();
        this.startTime = tournament.getStartTime();
        this.endTime = tournament.getEndTime();
        this.teamNum = tournament.getTeamNum();
        this.location = tournament.getLocation();
        this.series = tournament.getSeries();
        this.type = tournament.getType();
        this.status = tournament.getStatus();
        this.photoUrl = tournament.getPhotoUrl();
        this.teams = teams;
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

    public int getTeamNum() {
        return teamNum;
    }

    public void setTeamNum(int teamNum) {
        this.teamNum = teamNum;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getSeries() {
        return series;
    }

    public void setSeries(String series) {
        this.series = series;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public String getPhotoUrl() {
        return photoUrl;
    }

    public void setPhotoUrl(String photoUrl) {
        this.photoUrl = photoUrl;
    }

    public List<TournamentTeamEntryVO> getTeams() {
        return teams;
    }

    public void setTeams(List<TournamentTeamEntryVO> teams) {
        this.teams = teams;
    }
}
