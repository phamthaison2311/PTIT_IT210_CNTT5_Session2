package re.b3_ss2_it210.model;

import java.util.Date;

public class Order {
    private String id;
    private String productName;
    private double totalAmount;
    private Date orderDate;

    public Order() {
    }

    public Order(String id, String productName, double totalAmount, Date orderDate) {
        this.id = id;
        this.productName = productName;
        this.totalAmount = totalAmount;
        this.orderDate = orderDate;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Date getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }
}