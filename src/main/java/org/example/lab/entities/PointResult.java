package org.example.lab.entities;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class PointResult implements Serializable {
    private Long id;
    private Double x;
    private Double y;
    private Double r;
    private Boolean hit;
    private Long scriptTime;
    private LocalDateTime time;

    public PointResult() {
        this.time = LocalDateTime.now();
    }

    public PointResult(Double x, Double y, Double r, Boolean hit, Long scriptTime) {
        this();
        this.x = x;
        this.y = y;
        this.r = r;
        this.hit = hit;
        this.scriptTime = scriptTime;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Double getX() {
        return x;
    }

    public void setX(Double x) {
        this.x = x;
    }

    public Double getY() {
        return y;
    }

    public void setY(Double y) {
        this.y = y;
    }

    public Double getR() {
        return r;
    }

    public void setR(Double r) {
        this.r = r;
    }

    public Boolean getHit() {
        return hit;
    }

    public void setHit(Boolean hit) {
        this.hit = hit;
    }

    public Long getScriptTime() {
        return scriptTime;
    }

    public void setScriptTime(Long scriptTime) {
        this.scriptTime = scriptTime;
    }

    public LocalDateTime getTime() {
        return time;
    }

    public void setTime(LocalDateTime time) {
        this.time = time;
    }

    public String getFormattedTime() {
        if (time != null) {
            return time.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
        }
        return "";
    }
}