# Deployment Architecture

## System Architecture on Render

```
┌─────────────────────────────────────────────────────────────┐
│                         RENDER CLOUD                         │
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                    Web Service                         │ │
│  │  ┌──────────────────────────────────────────────────┐  │ │
│  │  │         TasteBite Application                    │  │ │
│  │  │                                                  │  │ │
│  │  │  • Apache Tomcat 10.1 (via webapp-runner)       │  │ │
│  │  │  • Java 17 Runtime                              │  │ │
│  │  │  • Servlets + JSP                               │  │ │
│  │  │  • Port: $PORT (dynamic)                        │  │ │
│  │  └──────────────────────────────────────────────────┘  │ │
│  │                                                         │ │
│  │  Environment Variables:                                │ │
│  │  • DATABASE_URL                                        │ │
│  │  • JAVA_OPTS                                           │ │
│  └────────────────────────────────────────────────────────┘ │
│                            │                                 │
│                            │ JDBC Connection                 │
│                            ▼                                 │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                  MySQL Database                        │ │
│  │  ┌──────────────────────────────────────────────────┐  │ │
│  │  │         fooddeliverydb                           │  │ │
│  │  │                                                  │  │ │
│  │  │  Tables:                                         │  │ │
│  │  │  • user                                          │  │ │
│  │  │  • restaurant                                    │  │ │
│  │  │  • menu                                          │  │ │
│  │  │  • order                                         │  │ │
│  │  │  • orderitem                                     │  │ │
│  │  └──────────────────────────────────────────────────┘  │ │
│  │                                                         │ │
│  │  Connection: Internal Database URL                     │ │
│  └────────────────────────────────────────────────────────┘ │
│                                                              │
└─────────────────────────────────────────────────────────────┘
                            │
                            │ HTTPS
                            ▼
                    ┌───────────────┐
                    │   Internet    │
                    │   (Users)     │
                    └───────────────┘
```

## Request Flow

```
User Browser
    │
    │ 1. HTTPS Request
    │
    ▼
Render Load Balancer
    │
    │ 2. Forward to Web Service
    │
    ▼
TasteBite Web Application
    │
    │ 3. Process Request (Servlet)
    │
    ├─── 4a. Query Database ──────┐
    │                              │
    │                              ▼
    │                        MySQL Database
    │                              │
    │ ◄─── 5a. Return Data ────────┘
    │
    │ 6. Render JSP
    │
    ▼
User Browser (Response)
```

## Deployment Flow

```
Developer
    │
    │ 1. git push
    │
    ▼
GitHub Repository
    │
    │ 2. Webhook trigger
    │
    ▼
Render Build System
    │
    │ 3. mvn clean package
    │
    ├─── Download dependencies
    ├─── Compile Java code
    ├─── Create WAR file
    └─── Download webapp-runner
    │
    │ 4. Build complete
    │
    ▼
Render Deployment
    │
    │ 5. Start webapp-runner
    │
    ▼
Application Running
    │
    │ 6. Health check
    │
    ▼
Live on Internet! 🎉
```

## Database Connection Flow

```
Application Startup
    │
    │ 1. Load DBconnection class
    │
    ▼
Check Environment
    │
    ├─── DATABASE_URL exists? ───┐
    │                            │
    │ NO                         │ YES
    │                            │
    ▼                            ▼
Use Local Config          Parse DATABASE_URL
    │                            │
    │ localhost:3306             │ Render MySQL
    │ root/password              │ user/pass from URL
    │                            │
    └────────┬───────────────────┘
             │
             │ 2. Create JDBC connection
             │
             ▼
    MySQL Connection Pool
             │
             │ 3. Ready for queries
             │
             ▼
    Application Ready
```

## File Structure on Render

```
/opt/render/project/src/
├── target/
│   ├── tastebite.war              ← Deployed WAR file
│   └── dependency/
│       └── webapp-runner.jar      ← Embedded Tomcat
├── src/
│   └── main/
│       ├── java/                  ← Compiled to .class
│       └── webapp/                ← Static resources
├── pom.xml                        ← Build configuration
└── Procfile                       ← Start command
```

## Environment Variables Flow

```
Render Dashboard
    │
    │ Set Environment Variables
    │
    ▼
┌─────────────────────────┐
│ DATABASE_URL            │ ──┐
│ JAVA_OPTS               │   │
└─────────────────────────┘   │
                              │
                              │ Injected at runtime
                              │
                              ▼
                    Application Process
                              │
                              │ System.getenv()
                              │
                              ▼
                    DBconnection.java
                              │
                              │ Parse and use
                              │
                              ▼
                    MySQL Connection
```

## Scaling Architecture (Future)

```
                    Load Balancer
                          │
        ┌─────────────────┼─────────────────┐
        │                 │                 │
        ▼                 ▼                 ▼
   Instance 1        Instance 2        Instance 3
        │                 │                 │
        └─────────────────┼─────────────────┘
                          │
                          ▼
                   MySQL Database
                   (with replication)
```

## Security Layers

```
┌──────────────────────────────────────┐
│  SSL/TLS Encryption (HTTPS)          │ ← Layer 1
├──────────────────────────────────────┤
│  Render Firewall                     │ ← Layer 2
├──────────────────────────────────────┤
│  Application Authentication          │ ← Layer 3
├──────────────────────────────────────┤
│  SQL Injection Prevention            │ ← Layer 4
├──────────────────────────────────────┤
│  Environment Variable Secrets        │ ← Layer 5
├──────────────────────────────────────┤
│  Database Access Control             │ ← Layer 6
└──────────────────────────────────────┘
```

## Monitoring Points

```
Application
    │
    ├─── Logs ──────────► Render Dashboard
    │
    ├─── Metrics ───────► Performance Monitoring
    │
    ├─── Errors ────────► Error Tracking
    │
    └─── Health ────────► Uptime Monitoring
```

## Backup Strategy

```
MySQL Database
    │
    │ Automated Daily Backups
    │
    ▼
Render Backup Storage
    │
    │ Retention: 7 days (Free tier)
    │
    ▼
Manual Export (Optional)
    │
    │ mysqldump
    │
    ▼
Local Storage / Cloud Storage
```

---

This architecture provides:
- ✅ High availability
- ✅ Automatic scaling
- ✅ SSL/TLS encryption
- ✅ Database backups
- ✅ Easy deployment
- ✅ Cost-effective (Free tier available)
