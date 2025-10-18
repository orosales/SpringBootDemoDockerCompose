"# Spring Boot User Management API with Docker Compose

A demonstration Spring Boot REST API application for user management, fully containerized with Docker Compose. This project showcases a complete microservice setup with PostgreSQL database, Redis caching, and admin tools.

## Features

- RESTful API for User CRUD operations
- PostgreSQL database with JPA/Hibernate
- Redis caching layer (with configurable cache annotations)
- Docker Compose orchestration for all services
- pgAdmin for database administration
- RedisInsight for cache monitoring
- Spring Boot Actuator for health monitoring
- Multi-profile configuration (dev, docker)

## Tech Stack

- **Framework**: Spring Boot 3.5.3
- **Language**: Java 17
- **Database**: PostgreSQL 15
- **Cache**: Redis 7
- **Build Tool**: Maven
- **Containerization**: Docker & Docker Compose

## Services

The application runs the following containerized services:

| Service | Port | Description |
|---------|------|-------------|
| Spring Boot App | 9090 | Main REST API application |
| PostgreSQL | 5432 | Primary database |
| pgAdmin | 8080 | Database administration UI |
| Redis | 6379 | Caching layer |
| RedisInsight | 5540 | Redis monitoring UI |

## API Endpoints

### User Management

- `GET /users` - Retrieve all users
- `GET /users/{id}` - Retrieve user by ID
- `POST /users` - Create new user
- `PUT /users/{id}` - Update existing user
- `DELETE /users/{id}` - Delete user

### Monitoring

- `GET /actuator/health` - Application health status
- `GET /actuator/info` - Application information

## Quick Start

### Prerequisites

- Docker and Docker Compose installed
- Java 17 (for local development)
- Maven (for local development)

### Run with Docker Compose

```bash
docker-compose up --build
```

This will start all services. Access them at:

- API: http://localhost:9090
- pgAdmin: http://localhost:8080 (admin@example.com / adminpassword)
- RedisInsight: http://localhost:5540

### Local Development

```bash
# Start only infrastructure services
docker-compose up db redis

# Run application locally
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

## Database Configuration

**Docker environment:**
- Database: mydatabase
- User: myuser
- Password: mypassword
- Host: db (container name)

## Project Structure

```
src/main/java/com/example/demo/
├── controllers/     # REST API endpoints
├── entity/          # JPA entities
├── repository/      # Data access layer
├── service/         # Business logic with caching
└── config/          # Application configuration
```

## Example API Usage

```bash
# Create a user
curl -X POST http://localhost:9090/users \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}'

# Get all users
curl http://localhost:9090/users

# Get user by ID
curl http://localhost:9090/users/1

# Update user
curl -X PUT http://localhost:9090/users/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Jane Doe","email":"jane@example.com"}'

# Delete user
curl -X DELETE http://localhost:9090/users/1
```

## Caching

The application includes Redis caching configuration in `UserService.java`. Cache annotations are currently commented out but can be enabled by uncommenting:

- `@Cacheable` on read operations
- `@CachePut` on create/update operations
- `@CacheEvict` on delete operations

## License

This project is a demonstration/learning application." 
