
package com.tap.listener;

import java.sql.Driver;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Enumeration;

import com.mysql.cj.jdbc.AbandonedConnectionCleanupThread;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class MySQLCleanupListener implements ServletContextListener {

    @Override
    public void contextDestroyed(ServletContextEvent event) {

        // Stop MySQL background cleanup thread
        try {
            AbandonedConnectionCleanupThread.checkedShutdown();
            System.out.println("MySQL cleanup thread stopped.");
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Deregister JDBC drivers loaded by this application
        ClassLoader applicationClassLoader =
                getClass().getClassLoader();

        Enumeration<Driver> drivers =
                DriverManager.getDrivers();

        while (drivers.hasMoreElements()) {
            Driver driver = drivers.nextElement();

            if (driver.getClass().getClassLoader()
                    == applicationClassLoader) {

                try {
                    DriverManager.deregisterDriver(driver);
                    System.out.println(
                        "MySQL JDBC driver deregistered."
                    );
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
