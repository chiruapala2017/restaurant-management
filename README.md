# Restaurant Management System

A Spring Boot REST API for managing restaurant operations including menu items, outlets, and menu-outlet associations.

## Features

| Feature | Status |
|---------|--------|
| Menu Management | ✅ Done |
| Outlet Management | 🔧 In Progress |
| Add Menu to Outlet | 🔧 In Progress |

---

## Tech Stack

| Technology | Version |
|------------|---------|
| Java | 21 |
| Spring Boot | 3.x |
| Maven | 3.x |
| Spring Data JPA | latest |
| Hibernate | latest |
| PostgreSQL | latest |
| JUnit | 5 |
| Mockito | latest |
| Cucumber | latest |

---

## Prerequisites

- Java 21 installed
- Maven 3.x installed
- Docker installed
- Git installed
- IDE — IntelliJ IDEA or VS Code

---

## Project Structure

```
restaurant-management/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/restaurant/
│   │   │       ├── controller/
│   │   │       ├── service/
│   │   │       ├── repository/
│   │   │       ├── entity/
│   │   │       ├── dto/
│   │   │       ├── mapper/
│   │   │       └── exception/
│   │   └── resources/
│   │       ├── application.yml
│   │       └── application-dev.yml
│   └── test/
│       ├── java/
│       │   └── com/restaurant/
│       │       ├── unit/
│       │       ├── integration/
│       │       └── bdd/
│       │           └── steps/
│       └── resources/
│           └── features/
├── docker-compose.yml
├── Dockerfile
├── pom.xml
└── README.md
```

---

## Getting Started

### Clone the repository

```bash
git clone https://github.com/chiruapala2017/restaurant-management.git
cd restaurant-management
```

### Run with Docker

```bash
docker-compose up --build
```

### Run with Maven

```bash
mvn clean install
mvn spring-boot:run
```

---

## Environment Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `DB_HOST` | PostgreSQL host | `localhost` |
| `DB_PORT` | PostgreSQL port | `5432` |
| `DB_NAME` | Database name | `restaurant_db` |
| `DB_USERNAME` | Database username | `postgres` |
| `DB_PASSWORD` | Database password | `secret` |
| `SERVER_PORT` | Application port | `8080` |
| `SPRING_PROFILES_ACTIVE` | Active Spring profile | `dev` |

---

## API Endpoints

| Method | Endpoint | Description | Status |
|--------|----------|-------------|--------|
| `POST` | `/api/v1/menu` | Create a menu item | ✅ Done |
| `GET` | `/api/v1/menu` | Get all menu items | ✅ Done |
| `POST` | `/api/v1/outlets` | Create an outlet | 🔧 In Progress |
| `POST` | `/api/v1/outlets/{outletId}/menu` | Add menu to outlet | 🔧 In Progress |

### POST `/api/v1/menu` — Create a Menu Item

**Request body:**

```json
{
  "name": "Butter Chicken",
  "description": "Creamy tomato based curry with tender chicken",
  "price": 18.50,
  "currency": "AUD",
  "category": "MAIN_COURSE",
  "isAvailable": true
}
```

**Response `201 Created`:**

```json
{
  "menuId": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
  "name": "Butter Chicken",
  "description": "Creamy tomato based curry with tender chicken",
  "price": 18.50,
  "currency": "AUD",
  "category": "MAIN_COURSE",
  "isAvailable": true,
  "createdAt": "2026-05-21T10:00:00"
}
```

---

## Error Responses

| HTTP Status | Code | Description |
|-------------|------|-------------|
| `400` | `VALIDATION_ERROR` | Request body failed validation |
| `404` | `RESOURCE_NOT_FOUND` | Requested resource does not exist |
| `409` | `DUPLICATE_RESOURCE` | Resource already exists |
| `422` | `BUSINESS_RULE_ERROR` | Business rule violation |
| `500` | `INTERNAL_SERVER_ERROR` | Unexpected server error |

**Sample error response body:**

```json
{
  "timestamp": "2026-05-21T10:00:00",
  "status": 400,
  "error": "VALIDATION_ERROR",
  "message": "Menu name must not be blank",
  "path": "/api/v1/menu"
}
```

---

## Running Tests

| Test Type | Command |
|-----------|---------|
| All tests | `mvn test` |
| Unit tests only | `mvn test -Dtest="**/unit/**"` |
| Integration tests | `mvn test -Dtest="**/integration/**"` |
| BDD tests | `mvn test -Dtest="**/bdd/**"` |
| With coverage | `mvn verify jacoco:report` |

---

## Docker

**`docker-compose.yml` services:**

| Service | Image | Port |
|---------|-------|------|
| `app` | `restaurant-app` | `8080` |
| `postgres` | `postgres:15-alpine` | `5432` |

```bash
# Start all services
docker-compose up --build

# Stop all services
docker-compose down

# View logs
docker-compose logs -f app
```

---

## Contributing

### Branching Strategy

| Branch Type | Naming Convention |
|-------------|-------------------|
| Feature | `feature/JIRA-ID-description` |
| Bugfix | `bugfix/JIRA-ID-description` |
| Hotfix | `hotfix/JIRA-ID-description` |

### Pull Request Checklist

- [ ] All tests pass
- [ ] Code coverage above 80%
- [ ] No SonarQube critical issues
- [ ] PR description references Jira ticket
- [ ] Reviewed by at least one team member

---

## Author

| Field | Value |
|-------|-------|
| Name | Chiranjib Bakchi |
| Role | AI-Powered Software Engineer |
| Company | CBA via HCLTech |
| GitHub | [chiruapala2017](https://github.com/chiruapala2017) |
| Email | chiranjib.bakchi@yahoo.com |

---

## Licence

MIT Licence
