package org.example.model;

import java.util.ArrayList;

public class Room {
    private int id;
    private String name;
    private int totalSeats;
    private ArrayList<Seat> seats;

    public Room() {
    }

    public Room(int id, String name, int totalSeats) {
        this.id = id;
        this.name = name;
        this.totalSeats = totalSeats;
    }

    public Room(int id, String name, int totalSeats, ArrayList<Seat> seats) {
        this.id = id;
        this.name = name;
        this.totalSeats = totalSeats;
        this.seats = seats;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getTotalSeats() {
        return totalSeats;
    }

    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }

    public ArrayList<Seat> getSeats() {
        return seats;
    }

    public void setSeats(ArrayList<Seat> seats) {
        this.seats = seats;
    }

    @Override
    public String toString() {
        return "Room{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", totalSeats=" + totalSeats +
                ", seats=" + seats +
                '}';
    }
}
