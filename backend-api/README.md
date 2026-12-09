# MealPrepMatch Backend API

## Project Overview

MealPrep Match is a meal-planning application that connects consumers with meal providers. Consumers can manage their profiles, dietary preferences, and meal plans, browse available meals, and review chefs. Chefs can register profiles and add meals to the platform with nutritional information and dietary tags.

This repository contains the backend API that supports these features. It provides REST endpoints for managing consumer profiles, chef profiles, meals, meal plans, dietary tags, blacklist tags, and reviews.

## UML Class Diagram

![UML class diagram](../backend-api/MealPrepMatchAPI_umlDiagram.jpg)

# API Overview

**Base URLs:**

- Local: `http://localhost:8080/api`
- Production: `https://mealprepmatch.onrender.com`

> **Cold-start note:** Render's free tier puts the service to sleep after approximately 15 minutes of inactivity. The first request after the service sleeps can take up to a minute to respond.

JSON request bodies are validated. The endpoint tables list applicable error codes:

- **400 Bad Request:** Invalid input or request parameters.
- **404 Not Found:** Requested resource does not exist.
- **409 Conflict:** Duplicate record or conflicting request.

## Profile and Discovery

These endpoints support consumer and chef registration, profile management, and discovery of available dietary tags.

| Method | Path | Purpose | Response Code | Error Codes | User Story |
|---|---|---|---|---|---|
| POST | `/api/consumers` | Register a consumer profile | 201 Created | 400, 409 | US-1 |
| GET | `/api/consumers` | List all consumers | 200 OK | — | US-1 |
| GET | `/api/consumers/{id}` | Read a consumer profile | 200 OK | 404 | US-1 |
| PUT | `/api/consumers/{id}` | Update profile, diet preferences, and blacklist | 200 OK | 400, 404 | US-1 |
| DELETE | `/api/consumers/{id}` | Delete a consumer | 204 No Content | 404 | US-1 |
| POST | `/api/chefs` | Register a chef profile | 201 Created | 400 | US-5 |
| GET | `/api/chefs` | List all chefs | 200 OK | — | US-5 |
| GET | `/api/diet-tags` | List available diet tags | 200 OK | — | US-2 |
| GET | `/api/blacklist-tags` | List available blacklist tags | 200 OK | — | US-2 |

### Example Consumer Request

```http
POST /api/consumers
Content-Type: application/json

{
  "name": "Jamie Carter",
  "email": "jamie@example.com",
  "password": "password123",
  "phoneNumber": "336-555-0142",
  "accountStatus": "ACTIVE",
  "preferredTags": ["VEGAN"],
  "blacklistedTags": ["PEANUTS"]
}
```

### Example Chef Request

```http
POST /api/chefs
Content-Type: application/json

{
  "name": "Maria Lopez",
  "email": "maria@example.com",
  "phoneNumber": "336-555-0101",
  "bio": "Meal prep chef specializing in high-protein, gluten-free dishes."
}
```

**Password and Security Information**

Passwords are accepted only by registration endpoints, hashed using BCrypt, and never included in API responses.

Authentication and authorization are not yet implemented. IDs included in request paths are not proof of identity. These endpoints should not be exposed to untrusted clients until access control is added.

## Meals and Meal Plans

These endpoints allow chefs to add meals to the catalog and consumers to browse meals and create meal plans.

| Method | Path | Purpose | Response Code | Error Codes | User Story |
|---|---|---|---|---|---|
| POST | `/api/meals/chef/{chefId}` | Chef adds a meal to the catalog | 201 Created | 400, 404 | US-6 |
| GET | `/api/meals` | Browse all available meals | 200 OK | — | US-2 |
| DELETE | `/api/meals/{mealId}` | Delete a meal | 204 No Content | 404 | US-6 |
| POST | `/api/meal-plans?consumerId={id}&mealIds={id,id}` | Create a meal plan from chosen meals | 201 Created | 400, 404 | US-3 |
| GET | `/api/meal-plans/{id}` | Read a meal plan | 200 OK | 404 | US-3 |
| GET | `/api/meal-plans?consumerId={id}` | List a consumer's meal plans | 200 OK | 400 | US-3 |
| DELETE | `/api/meal-plans/{id}` | Delete a meal plan | 204 No Content | 404 | US-3 |

### Example Meal Request

```http
POST /api/meals/chef/{chefId}
Content-Type: application/json

{
  "name": "Grilled Chicken Bowl",
  "description": "Chicken, rice, and broccoli",
  "calories": 550,
  "carbohydrates": 45,
  "protein": 40,
  "fat": 15,
  "dietTags": ["LOW_FAT"],
  "blacklistTags": []
}
```

### Example Meal Plan Request

```http
POST /api/meal-plans?consumerId=1&mealIds=3,4,5
Content-Type: application/json

{
  "weeks": 2,
  "description": "High-protein plan for two weeks",
  "calories": 1800
}
```

The consumer and selected meals are linked by ID through the query parameters. Any `mealsThisWeek` value sent in the request body is ignored.

Dietary and blacklist tag values must match the enum constants exactly. Invalid tag values return 400 Bad Request.

## Reviews and Ratings

The review endpoints allow consumers to submit reviews for chefs and retrieve existing reviews.

| Method | Path | Purpose | Response Code | Error Codes | User Story |
|---|---|---|---|---|---|
| POST | `/api/reviews?chefId={chefId}&consumerId={consumerId}` | Consumer reviews a chef | 201 Created | 400, 404, 409 | US-4 |
| GET | `/api/reviews` | View all reviews | 200 OK | — | US-4 |
| GET | `/api/reviews/{id}` | Read one review | 200 OK | 404 | US-4 |
| DELETE | `/api/reviews/{id}` | Delete a review | 204 No Content | 404 | US-4 |

### Example Review Request

```http
POST /api/reviews?chefId=1&consumerId=2
Content-Type: application/json

{
  "rating": 5,
  "comment": "Great portions and the meals stayed fresh all week."
}
```

### Example Review Response

```json
{
  "id": 1,
  "rating": 5,
  "comment": "Great portions and the meals stayed fresh all week.",
  "consumer": {
    "id": 2,
    "name": "Jamie Carter",
    "email": "jamie@example.com",
    "phoneNumber": "336-555-0142",
    "accountStatus": "ACTIVE",
    "preferredTags": ["VEGAN"],
    "blacklistedTags": ["PEANUTS"]
  },
  "chef": {
    "id": 1,
    "name": "Maria Lopez",
    "email": "maria@example.com",
    "phoneNumber": "336-555-0101",
    "bio": "Meal prep chef specializing in high-protein, gluten-free dishes."
  }
}
```

The chef and consumer are linked by ID through the query parameters, so they are not included in the request body. Any `id` sent in the body is ignored.

**Review Validation**

- `rating` is required and must be a whole number from 1 to 5.
- `comment` is optional and has a maximum length of 1,000 characters.
- Invalid input returns 400 Bad Request.
- A missing chef or consumer returns 404 Not Found.
- A consumer can review a given chef only once. A second attempt returns 409 Conflict.

## Error Handling

The API uses standard HTTP response codes to communicate the result of requests.

| Status Code | Meaning |
|---|---|
| 200 OK | Request completed successfully. |
| 201 Created | A new resource was successfully created. |
| 204 No Content | Resource was successfully deleted. |
| 400 Bad Request | Request contains invalid input. |
| 404 Not Found | Requested resource could not be found. |
| 409 Conflict | Request conflicts with an existing resource. |

## Running the Application Locally

### Requirements

- Java
- Maven
- PostgreSQL database
- An IDE such as IntelliJ IDEA or Visual Studio Code

### Setup Instructions

1. Clone the project repository.
2. Open the project in your IDE.
3. Navigate to the `backend-api` directory.
4. Configure the database connection using the application's database configuration.
5. Make sure the PostgreSQL database is running and accessible.
6. Start the application using Maven:

```bash
mvn spring-boot:run
```

7. The local API will be available at:

```text
http://localhost:8080/api
```

## Project Structure

The backend API is organized into the following main packages:

```text
backend-api/
└── src/
    └── main/
        ├── java/
        │   └── com/example/mealprepmatch/
        │       ├── controller/
        │       ├── entity/
        │       ├── mvc/
        │       ├── repository/
        │       └── service/
        └── resources/
            ├── templates/
            └── static/
                ├── images/
                └── styles.css
```

- **controller:** Handles incoming API and web requests.
- **entity:** Contains the application's database entities and data models.
- **mvc:** Contains MVC-related web functionality.
- **repository:** Handles database access through Spring Data JPA.
- **service:** Contains application logic and business operations.
- **templates:** Contains FreeMarker HTML templates.
- **static:** Contains CSS stylesheets and image resources.

## Technologies Used

- Java
- Spring Boot
- Spring MVC
- Spring Data JPA
- Hibernate
- PostgreSQL
- FreeMarker
- Maven
- HTML and CSS

## Project Goal

MealPrep Match aims to simplify meal planning by connecting consumers with meal providers through a centralized platform. By supporting dietary preferences, ingredient restrictions, nutritional information, meal plans, and customer reviews, the application helps consumers make informed food choices while giving providers tools to share and manage their meal offerings.