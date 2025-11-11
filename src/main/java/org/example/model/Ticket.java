package org.example.model;

import java.util.Date;

public class Ticket {
    private int id;
    private ScheduleScreening scheduleScreening;
    private Seat seat;
    private double price;
    private Date bookingTime;

    public Ticket() {
    }

    public Ticket(Seat seat) {
        this.seat = seat;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public ScheduleScreening getScheduleScreening() {
        return scheduleScreening;
    }

    public void setScheduleScreening(ScheduleScreening scheduleScreening) {
        this.scheduleScreening = scheduleScreening;
    }

    public Seat getSeat() {
        return seat;
    }

    public void setSeat(Seat seat) {
        this.seat = seat;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public Date getBookingTime() {
        return bookingTime;
    }

    public void setBookingTime(Date bookingTime) {
        this.bookingTime = bookingTime;
    }

    @Override
    public String toString() {
        return "Ticket{" +
                "id=" + id +
                ", scheduleScreening=" + scheduleScreening +
                ", seat=" + seat +
                ", price=" + price +
                ", bookingTime=" + bookingTime +
                '}';
    }
}
