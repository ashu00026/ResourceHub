package com.CodeWeb.springboot.config;

import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.ResultSet;

/**
 * Creates the schema, sample resources and sample users on first startup.
 * If the "members" table already exists, nothing is touched, so existing data is kept.
 */
@Component
public class DatabaseInitializer implements ApplicationRunner {

    private final DataSource dataSource;
    private final JdbcTemplate jdbcTemplate;
    private final PasswordEncoder passwordEncoder;

    public DatabaseInitializer(DataSource dataSource, JdbcTemplate jdbcTemplate, PasswordEncoder passwordEncoder) {
        this.dataSource = dataSource;
        this.jdbcTemplate = jdbcTemplate;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(ApplicationArguments args) throws Exception {
        System.out.println("[DatabaseInitializer] Connected to database: "
                + jdbcTemplate.queryForObject("SELECT DATABASE()", String.class));
        boolean membersExisted = tableExists("members");
        boolean resourceExisted = tableExists("resource");

        // Tables are only created when missing (IF NOT EXISTS), so existing data is never touched.
        new ResourceDatabasePopulator(new ClassPathResource("db/schema.sql")).execute(dataSource);

        // Sample resources: only when the resource table was just created.
        if (!resourceExisted) {
            System.out.println("[DatabaseInitializer] Loading sample resources...");
            new ResourceDatabasePopulator(new ClassPathResource("db/resources.sql")).execute(dataSource);
        }

        // Sample logins: only when the members table was just created, or is completely empty.
        Integer userCount = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM members", Integer.class);
        if (!membersExisted || userCount == null || userCount == 0) {
            System.out.println("[DatabaseInitializer] Creating sample users...");
            // Passwords are stored BCrypt-hashed.
            createUser("admin", "admin123", "ROLE_EMPLOYEE", "ROLE_MANAGER", "ROLE_ADMIN");
            createUser("manager", "manager123", "ROLE_EMPLOYEE", "ROLE_MANAGER");
            createUser("employee", "employee123", "ROLE_EMPLOYEE");
        } else {
            System.out.println("[DatabaseInitializer] Users already present, nothing to seed.");
        }
    }

    private boolean tableExists(String table) throws Exception {
        try (Connection c = dataSource.getConnection();
             ResultSet rs = c.getMetaData().getTables(c.getCatalog(), null, table, new String[]{"TABLE"})) {
            return rs.next();
        }
    }

    private void createUser(String userId, String rawPassword, String... roles) {
        jdbcTemplate.update("INSERT INTO members (user_id, pw, active) VALUES (?, ?, 1)",
                userId, passwordEncoder.encode(rawPassword));
        for (String role : roles) {
            jdbcTemplate.update("INSERT INTO roles (user_id, role) VALUES (?, ?)", userId, role);
        }
    }
}
