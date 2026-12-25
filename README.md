# Business Performance Dashboard 📈
Developed an **interactive Tableau dashboard** using a ride-hailing bookings dataset prepared in Microsoft Excel and loaded into MySQL for **SQL query development**. The dashboard analyzes **103K+ bookings**, **₱35.1M in gross booking revenue**, ride completion and cancellation rates, and vehicle performance, transforming raw data into actionable insights to identify operational inefficiencies and support data-driven business decisions.

## 🛠️ About 
**Interactive Dashboard View:** [🔗Github Page](https://paolaguer.github.io/Business-Performance-Dashboard/)

**Dataset:** [🔗Bookings Dataset.xlsx](https://github.com/paolaguer/Business-Performance-Dashboard/blob/main/Bookings%20Dataset.xlsx)

**Tableau Dashboard:** [🔗Business Performance Dashboard.twbx](https://github.com/paolaguer/Business-Performance-Dashboard/blob/main/OLA%20Business%20Performance%20Dashboard.twbx)

**Goal:** Create a business performance dashboard to monitor booking activity, analyze revenue and cancellation patterns, evaluate vehicle performance, and identify opportunities to improve operational efficiency and customer experience.

**Description:** The dataset contains ride-hailing booking records for July 2024. Each booking is identified by a unique `Booking_ID` and associated with a `Customer_ID`. The following are the dataset's key columns:

| Column | Description |
|--------|-------------|
| `Booking_ID` | Unique identifier for each ride. |
| `Customer_ID` | ID of the customer who booked the ride. |
| `Vehicle_Type` | Type of vehicle used (e.g., Prime Sedan, Auto, etc.). |
| `Booking_Status` | Status of the ride (e.g., Success, Cancelled by Customer, etc.). |
| `Ride_Distance` | Distance covered in the ride (in kilometers). |
| `Payment_Method` | Mode of payment used for the ride (e.g., UPI, Card, Cash). |
| `Driver_Ratings` | Ratings provided by customers to the drivers (out of 5). |
| `Customer_Rating` | Ratings provided by drivers to the customers (out of 5). |
| `Booking_Value` | Monetary value of the completed ride (in PHP). |
| `Incomplete_Rides` | A flag to indicate whether the ride was completed or not. |
| `Incomplete_Rides_Reason` | If the ride was incomplete, this column stores the reason. |

**Skills:** Dataset Preparation, SQL Query Development, Data Extraction, Data Filtering and Aggregation, Data Visualization, KPI Development, Exploratory Data Analysis (EDA), Operational Performance Analysis

**Tech:** Excel, MySQL, and Tableau

**Results:** Identifying Booking Cancellation Patterns, Analyzing Revenue Distribution, Evaluating Ride Completion Rates, Identifying High-Value Customers, Assessing Driver Fulfillment Challenges, Comparing Vehicle Performance Metrics

## 🖼️ Dashboard Preview

![Dashboard Preview.png](https://github.com/paolaguer/Business-Performance-Dashboard/blob/main/Dashboard%20Preview.png "Dashboard Preview")

**Business Insights:** 
- Total gross booking revenue of **P35.1M** where **95.3%** comes from Cash and UPI payments.
- A completion rate of **62.09%** and a concerning cancellation rate of **37.91%.**
- **27.72%** of bookings are due to driver-side cancellations. 
- Highest individual customer spend reached a total of **P6,019**.

**Actionable Recommendations:**
- Maintain the reliability of Cash and UPI payments while evaluating opportunities to adopt card payments.
- Investigate driver availability, vehicle health, and acceptance behavior to increase operational efficiency and reduce high cancellation rate.
- Examine spending frequency and design potential loyalty-program for high-value customers.
