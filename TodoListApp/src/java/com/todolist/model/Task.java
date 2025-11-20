package com.todolist.model;

public class Task {
    private int id;
    private int userId;
    private String title;
    private boolean isComplete;

    public Task() {}

    public Task(int userId, String title, boolean isComplete) {
        this.userId = userId;
        this.title = title;
        this.isComplete = isComplete;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public boolean isComplete() { return isComplete; }
    public void setComplete(boolean isComplete) { this.isComplete = isComplete; }
}