# Flight Booking System

An intermediate-level online flight ticket booking web application built with Java Servlets, JSP, JDBC, MySQL, Tailwind CSS, and Apache Tomcat using MVC architecture.

## Project Structure

```text
FlightBookingSystem
├── pom.xml
├── database
│   └── flight_booking_db.sql
├── src
│   └── main
│       ├── java
│       │   ├── controller
│       │   ├── dao
│       │   ├── model
│       │   └── util
│       └── webapp
│           ├── WEB-INF
│           │   └── web.xml
│           ├── css
│           └── *.jsp
```

## Software Required

1. JDK 11 or later
2. Apache Maven 3.8+
3. MySQL Server 8+
4. Apache Tomcat 10+

## Database Setup

1. Open MySQL.
2. Run the SQL script from `database/flight_booking_db.sql`.
3. Update database credentials in `src/main/java/util/DBConnection.java` if your MySQL username or password is different.

## Build and Deploy

1. Open the project in your IDE.
2. Run:

```bash
mvn clean package
```

3. The generated WAR file will be available at `target/FlightBookingSystem.war`.
4. Deploy the WAR to Apache Tomcat 10.
5. Start Tomcat and open:

```text
http://localhost:8080/FlightBookingSystem/
```

## Build With Bundled Tomcat And Connector

If you want to use the local folders already present in this project:

```bash
sh build_local.sh
sh apache-tomcat-10.1.52/bin/catalina.sh run
```

This compiles the project directly with `javac`, uses the bundled `mysql-connector-j-9.6.0.jar`, and deploys the app as an exploded directory into the bundled Tomcat.

## Default Admin Login

- Email: `admin@flight.com`
- Password: `admin123`

## User Flow

1. Register a new user account.
2. Login as a user.
3. Search flights dynamically using source, destination, and date (with AJAX for seamless loading).
4. Book seats on an available flight.
5. View or cancel bookings from booking history.

## Admin Flow

1. Login from the admin login page.
2. Add new flights.
3. Update or delete flights.
4. View all bookings.
5. View all registered users.
