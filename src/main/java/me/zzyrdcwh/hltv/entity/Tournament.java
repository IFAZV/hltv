package me.zzyrdcwh.hltv.entity;

import java.time.LocalDate;
import java.util.Date;

public class Tournament {
    private int tournamentId;
    private String tournamentName;
    private LocalDate startTime;
    private LocalDate endTime;
    private int teamNum;
    private String location;
    private String series;
    private String type;
    private String photoUrl;
    private int status;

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

    public String getPhotoUrl() {
        return photoUrl;
    }

    public void setPhotoUrl(String photoUrl) {
        this.photoUrl = photoUrl;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Tournament{" +
                "tournamentId=" + tournamentId +
                ", tournamentName='" + tournamentName + '\'' +
                ", startTime=" + startTime +
                ", endTime=" + endTime +
                ", teamNum=" + teamNum +
                ", location='" + location + '\'' +
                ", series='" + series + '\'' +
                ", type='" + type + '\'' +
                ", photoUrl='" + photoUrl + '\'' +
                ", status=" + status +
                '}';
    }
}
