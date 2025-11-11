package org.example.model;

import java.util.Date;

public class Invoice
{
    private int id;
    private Date invoiceDate;
    private double totalAmount;
    private String paymentMethod;
    private User employee;

    public Invoice()
    {
    }

    public int getId()
    {
        return id;
    }

    public void setId(int id)
    {
        this.id = id;
    }

    public Date getInvoiceDate()
    {
        return invoiceDate;
    }

    public void setInvoiceDate(Date invoiceDate)
    {
        this.invoiceDate = invoiceDate;
    }

    public double getTotalAmount()
    {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount)
    {
        this.totalAmount = totalAmount;
    }

    public String getPaymentMethod()
    {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod)
    {
        this.paymentMethod = paymentMethod;
    }

    public User getEmployee()
    {
        return employee;
    }

    public void setEmployee(User employee)
    {
        this.employee = employee;
    }
}
