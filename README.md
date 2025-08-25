# Spring Boot + Vue.js + TypeScript Application

A simple web application built with Spring Boot (backend), Vue.js + TypeScript (frontend), PostgreSQL database, and Liquibase for database migrations.

## Technologies Used

### Backend
- **Spring Boot 3.2.0** - Java web framework
- **Gradle** - Build tool
- **PostgreSQL** - Database
- **Liquibase** - Database migration tool
- **JPA/Hibernate** - ORM

### Frontend
- **Vue.js 3** - JavaScript framework
- **TypeScript** - Type-safe JavaScript
- **Vite** - Build tool and dev server
- **Axios** - HTTP client

### Infrastructure
- **Docker** - Containerization
- **Docker Compose** - Multi-container orchestration

## Project Structure

```
spring-boot-vue-app/
├── src/main/java/com/example/springbootvue/
│   ├── SpringBootVueApplication.java
│   └── controller/
│       └── HelloController.java
├── src/main/resources/
│   ├── application.properties
│   └── db/changelog/
│       ├── db.changelog-master.xml
│       └── changes/
│           └── 001-initial-schema.xml
├── frontend/
│   ├── src/
│   │   ├── App.vue
│   │   ├── main.ts
│   │   └── vite-env.d.ts
│   ├── index.html
│   ├── package.json
│   ├── tsconfig.json
│   ├── tsconfig.node.json
│   ├── vite.config.ts
│   ├── Dockerfile
│   └── nginx.conf
├── build.gradle
├── Dockerfile
├── docker-compose.yml
└── README.md
```

## Quick Start with Docker

1. **Clone and navigate to the project:**
   ```bash
   cd spring-boot-vue-app
   ```

2. **Start all services with Docker Compose:**
   ```bash
   docker-compose up --build
   ```

3. **Access the application:**
   - Frontend: http://localhost
   - Backend API: http://localhost:8080/api/hello
   - PostgreSQL: localhost:5432

## Development Setup

### Prerequisites
- Java 17 or higher
- Node.js 18 or higher
- PostgreSQL 15 or higher
- Docker and Docker Compose (optional)

### Backend Development

1. **Build the Spring Boot application:**
   ```bash
   ./gradlew build
   ```

2. **Run the application:**
   ```bash
   ./gradlew bootRun
   ```

### Frontend Development

1. **Install dependencies:**
   ```bash
   cd frontend
   npm install
   ```

2. **Start development server:**
   ```bash
   npm run dev
   ```

3. **Build for production:**
   ```bash
   npm run build
   ```

## Database Setup

The application uses PostgreSQL with Liquibase for database migrations. The database schema is automatically created when the application starts.

### Manual Database Setup (if not using Docker)

1. **Create PostgreSQL database:**
   ```sql
   CREATE DATABASE springbootvue;
   CREATE USER postgres WITH PASSWORD 'password';
   GRANT ALL PRIVILEGES ON DATABASE springbootvue TO postgres;
   ```

2. **Update application.properties** with your database credentials if different from defaults.

## API Endpoints

- `GET /api/hello` - Returns a simple "Hello World" message

## Docker Commands

### Build and run all services
```bash
docker-compose up --build
```

### Run in background
```bash
docker-compose up -d
```

### Stop all services
```bash
docker-compose down
```

### View logs
```bash
docker-compose logs -f
```

### Rebuild specific service
```bash
docker-compose build backend
docker-compose up backend
```

## Features

- ✅ Spring Boot 3.2.0 with Java 17
- ✅ Gradle build system
- ✅ PostgreSQL database integration
- ✅ Liquibase database migrations
- ✅ Vue.js 3 with TypeScript
- ✅ Vite build tool
- ✅ Docker containerization
- ✅ Docker Compose orchestration
- ✅ Simple Hello World API
- ✅ Modern, responsive UI
- ✅ API proxy configuration

## Troubleshooting

### Common Issues

1. **Port conflicts:** Make sure ports 80, 8080, and 5432 are available
2. **Database connection:** Ensure PostgreSQL is running and accessible
3. **Build issues:** Clean and rebuild with `./gradlew clean build`

### Logs
- Backend logs: `docker-compose logs backend`
- Frontend logs: `docker-compose logs frontend`
- Database logs: `docker-compose logs postgres`

## Next Steps

This is a basic starter application. You can extend it by:

1. Adding more API endpoints
2. Creating database entities and repositories
3. Implementing authentication
4. Adding more Vue.js components
5. Implementing real-time features with WebSocket
6. Adding unit and integration tests
