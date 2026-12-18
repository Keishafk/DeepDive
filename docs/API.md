# API Documentation

## 1. Overview

Deep Dive uses a REST API to provide verified Subnautica world data to the frontend.

The API is built with Node.js and Express and uses PostgreSQL through Prisma ORM.

The initial API is read-only for public game data. Users can retrieve resources, creatures, locations, biomes, and search results.

Custom markers are stored in the browser using `localStorage`. They are not sent to the backend in the initial version.

### Base URL

Development:

```text
http://localhost:3000/api
```

The port may change depending on the backend environment configuration.

### API Principles

- Use REST conventions.
- Use JSON for request and response bodies.
- Use HTTP status codes correctly.
- Validate query parameters and route parameters.
- Keep database access inside backend services or data-access modules.
- Never expose database credentials to the frontend.
- Keep public game-data endpoints read-only.
- Return consistent response and error structures.

---

## 2. Environment Variables

Backend environment variables must be stored in the server's `.env` file.

| Variable | Description | Example |
|---|---|---|
| `PORT` | Backend server port | `3000` |
| `NODE_ENV` | Runtime environment | `development` |
| `DATABASE_URL` | PostgreSQL connection string | `postgresql://user:password@localhost:5432/deep_dive` |
| `CORS_ORIGIN` | Allowed frontend origin | `http://localhost:5500` |

### Environment Rules

- Never commit `.env` to GitHub.
- Commit `.env.example` with placeholder values.
- Do not place database credentials in frontend files.
- Validate required environment variables when the backend starts.
- Use different environment values for development, testing, and production.

---

## 3. Standard Response Format

### Successful Response

Successful API responses should use a consistent JSON structure.

```json
{
  "data": {
    "id": 1,
    "name": "Example Resource"
  }
}
```

For collection responses:

```json
{
  "data": [
    {
      "id": 1,
      "name": "Example Resource"
    }
  ],
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 1
  }
}
```

The `meta` object is used when pagination is supported.

### Error Response

All API errors should follow a consistent structure.

```json
{
  "error": {
    "code": "RESOURCE_NOT_FOUND",
    "message": "The requested resource was not found."
  }
}
```

Optional validation details may be included:

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "The request contains invalid parameters.",
    "details": [
      {
        "field": "minDepth",
        "message": "Must be a valid number."
      }
    ]
  }
}
```

---

## 4. API Endpoints

All endpoints are prefixed with `/api`.

### 4.1 Health Check

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/health` | Checks whether the API is running. |

**Purpose:**

Allows the frontend and deployment environment to check API availability.

**Expected response:**

```json
{
  "data": {
    "status": "ok"
  }
}
```

The health check should not expose database credentials or other sensitive configuration.

### 4.2 Resources

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/resources` | Retrieves resources. |
| GET | `/api/resources/:id` | Retrieves one resource by ID. |
| GET | `/api/resources/:id/locations` | Retrieves known spawn locations for a resource. |

**Supported query parameters for `/api/resources`:**

| Parameter | Description |
|---|---|
| `q` | Searches resource names. |
| `category` | Filters by resource category. |
| `biome` | Filters by biome. |
| `minDepth` | Sets the minimum depth filter. |
| `maxDepth` | Sets the maximum depth filter. |
| `accuracy` | Filters by location accuracy. |
| `page` | Selects the result page. |
| `limit` | Sets the maximum number of results per page. |

**Database mapping:**

- `resources` stores resource information.
- `resource_spawns` stores resource spawn locations and related biome information.
- `biomes` identifies the biome associated with a spawn record.
- `data_sources` stores the source used to verify the information.

**Example resource response:**

```json
{
  "data": {
    "id": 1,
    "name": "Example Resource",
    "category": "Mineral",
    "description": "Example description."
  }
}
```

**Example spawn location response:**

```json
{
  "data": [
    {
      "id": 1,
      "resourceId": 1,
      "biomeId": 2,
      "x": 120,
      "y": -40,
      "z": 250,
      "accuracy": "EXACT",
      "spawnType": "OUTCROP"
    }
  ]
}
```

Coordinates may be null when only a general region or biome is known.

### 4.3 Creatures

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/creatures` | Retrieves creatures. |
| GET | `/api/creatures/:id` | Retrieves one creature by ID. |
| GET | `/api/creatures/:id/habitats` | Retrieves known habitats of a creature. |

**Supported query parameters for `/api/creatures`:**

| Parameter | Description |
|---|---|
| `q` | Searches creature names. |
| `type` | Filters by creature type. |
| `danger` | Filters by danger classification. |
| `biome` | Filters by biome. |
| `minDepth` | Sets the minimum depth filter. |
| `maxDepth` | Sets the maximum depth filter. |
| `page` | Selects the result page. |
| `limit` | Sets the maximum number of results per page. |

**Database mapping:**

- `creatures` stores creature information.
- `creature_habitats` stores known creature habitats.
- `biomes` identifies the associated biome.
- `data_sources` stores the source used to verify the information.

**Example creature response:**

```json
{
  "data": {
    "id": 1,
    "name": "Example Creature",
    "type": "Fauna",
    "danger": "HOSTILE",
    "description": "Example description."
  }
}
```

**Example habitat response:**

```json
{
  "data": [
    {
      "id": 1,
      "creatureId": 1,
      "biomeId": 2,
      "minDepth": 100,
      "maxDepth": 300
    }
  ]
}
```

### 4.4 Locations

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/locations` | Retrieves known world locations. |
| GET | `/api/locations/:id` | Retrieves one location by ID. |

**Supported query parameters for `/api/locations`:**

| Parameter | Description |
|---|---|
| `q` | Searches location names. |
| `category` | Filters by location category. |
| `biome` | Filters by biome. |
| `accuracy` | Filters by location accuracy. |
| `page` | Selects the result page. |
| `limit` | Sets the maximum number of results per page. |

**Location categories may include:**

- Lifepod
- Wreck
- Landmark
- Facility
- Other points of interest

**Database mapping:**

- `locations` stores location information and coordinates.
- `biomes` identifies the associated biome when known.
- `data_sources` stores the source used to verify the information.

**Example location response:**

```json
{
  "data": {
    "id": 1,
    "name": "Lifepod 5",
    "category": "LIFEPOD",
    "x": 0,
    "y": 0,
    "z": 0,
    "accuracy": "EXACT",
    "description": "The player's starting lifepod."
  }
}
```

Coordinates above are illustrative and must not be treated as verified game data.

### 4.5 Biomes

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/biomes` | Retrieves available biomes. |
| GET | `/api/biomes/:id` | Retrieves one biome by ID. |

**Supported query parameters for `/api/biomes`:**

| Parameter | Description |
|---|---|
| `q` | Searches biome names. |
| `page` | Selects the result page. |
| `limit` | Sets the maximum number of results per page. |

**Database mapping:**

- `biomes` stores biome information.

**Example biome response:**

```json
{
  "data": {
    "id": 1,
    "name": "Safe Shallows",
    "description": "A relatively shallow biome."
  }
}
```

### 4.6 Global Search

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/search?q=` | Searches across supported game data. |

**Query parameters:**

| Parameter | Description |
|---|---|
| `q` | Search term. Required. |
| `type` | Optional filter for `resource`, `creature`, `location`, or `biome`. |

Global search should return matching records grouped or labeled by their entity type.

**Example response:**

```json
{
  "data": {
    "resources": [],
    "creatures": [],
    "locations": [],
    "biomes": []
  }
}
```

The response should contain only the groups requested or supported by the search implementation.

---

## 5. Filtering, Sorting, and Pagination

### Filtering

The backend must validate filter values before querying the database.

Examples:

```text
GET /api/resources?category=Mineral
GET /api/creatures?danger=HOSTILE
GET /api/locations?category=WRECK
```

Filters should be combined when multiple valid parameters are provided.

### Depth Filtering

Depth filters must use the project's agreed depth convention.

- Validate numeric values.
- Reject invalid ranges.
- Do not assume that every record has a known depth.
- Preserve records with unknown depth when the selected filter allows them.

### Accuracy Filtering

Supported accuracy values:

| Value | Meaning |
|---|---|
| `EXACT` | Verified coordinate information. |
| `APPROXIMATE` | Estimated coordinate information. |
| `REGION` | Only a general region is known. |

The API must preserve the accuracy classification of each record.

### Pagination

Collection endpoints may support:

- `page`: page number, starting at 1.
- `limit`: number of records per page.

The backend must validate pagination values and enforce a reasonable maximum limit.

---

## 6. Coordinate and Map Data Handling

The API returns game-world coordinates using the X, Y, and Z axes.

| Coordinate | Meaning |
|---|---|
| X | Horizontal position. |
| Y | Vertical position. |
| Z | Horizontal position. |

### Coordinate Rules

- Preserve the original game coordinates.
- Do not silently modify stored coordinates.
- Allow null coordinates for regional records.
- Return the accuracy classification alongside location data.
- Do not treat approximate coordinates as exact.

The frontend is responsible for converting X and Z coordinates into Leaflet map positions using the configured map calibration.

The API does not initially provide a map-pixel conversion endpoint.

The Y coordinate should be displayed as raw vertical coordinate data unless a verified depth conversion reference has been established.

---

## 7. Validation and Error Handling

The backend must validate:

- Route IDs.
- Search terms.
- Filter values.
- Numeric depth parameters.
- Pagination values.
- Coordinate-related values where applicable.

Invalid requests must return an appropriate HTTP status code and a consistent error response.

### HTTP Status Codes

| Status | Meaning | Example |
|---|---|---|
| 200 | OK | Data retrieved successfully. |
| 400 | Bad Request | Invalid query parameter. |
| 404 | Not Found | Requested record does not exist. |
| 422 | Unprocessable Entity | Request values fail validation. |
| 500 | Internal Server Error | Unexpected backend error. |
| 503 | Service Unavailable | Required database service is unavailable. |

The backend must not expose stack traces, database credentials, SQL statements, or internal configuration in production error responses.

---

## 8. Data Source and Verification

Game data must be traceable to its source.

The `data_sources` table stores source information used to verify resources, creatures, habitats, and locations.

Where applicable, API responses should expose source metadata or a source reference.

### Data Accuracy Rules

- Verified coordinates must be marked `EXACT`.
- Estimated coordinates must be marked `APPROXIMATE`.
- General biome or regional information must be marked `REGION`.
- Missing information must not be replaced with invented values.
- Conflicting sources must be reviewed before updating verified records.
- Imported community data must be checked before being treated as verified.

---

## 9. Side-Effect Checklist

The initial API is read-only for public game data.

| Operation | Initial Behavior | Side Effect |
|---|---|---|
| Retrieve resources | Supported | None |
| Retrieve creatures | Supported | None |
| Retrieve locations | Supported | None |
| Retrieve biomes | Supported | None |
| Search game data | Supported | None |
| Create custom marker | Frontend only | Updates localStorage |
| Edit custom marker | Frontend only | Updates localStorage |
| Delete custom marker | Frontend only | Updates localStorage |
| Import game data | Manual/development process | Updates database |

### Mutation Rules

- GET endpoints must not modify persistent game data.
- Custom marker changes must be stored locally in the browser.
- Database imports must be controlled and reviewed.
- Future administrative endpoints must require authentication and authorization.
- Destructive database operations must not be exposed through public endpoints.

---

## 10. Security Requirements

- Restrict CORS to approved frontend origins.
- Validate and sanitize user-provided input.
- Use Prisma parameterized database operations.
- Keep database credentials in environment variables.
- Do not expose private server configuration.
- Use HTTPS in production.
- Apply appropriate request limits and timeouts.
- Avoid returning unnecessary database fields.
- Keep administrative operations separate from public read-only endpoints.

---

## 11. Frontend Integration

The frontend communicates with the backend through JavaScript API modules.

Suggested structure:

```text
client/
└── js/
    └── api/
        ├── api.js
        ├── resources.js
        ├── creatures.js
        ├── locations.js
        └── biomes.js
```

### Integration Responsibilities

- `api.js`: Shared API base URL, request handling, and error handling.
- `resources.js`: Resource-related requests.
- `creatures.js`: Creature-related requests.
- `locations.js`: Location-related requests.
- `biomes.js`: Biome-related requests.

The frontend should:

1. Send requests to the backend.
2. Handle loading states.
3. Display returned data.
4. Handle empty results.
5. Display meaningful error messages.
6. Avoid duplicating database filtering logic when the API already supports the filter.

Custom markers remain separate from API requests and use browser `localStorage`.

---

## 12. Testing Requirements

API tests should cover:

- Health check availability.
- Successful collection retrieval.
- Successful individual record retrieval.
- Invalid record IDs.
- Missing records.
- Search behavior.
- Filter combinations.
- Invalid query parameters.
- Pagination boundaries.
- Records with null coordinates.
- Exact, approximate, and regional accuracy classifications.
- Database connection failures.
- Consistent error response structures.

Tests must use controlled test data and must not modify production records.

---

## 13. API Maintenance

The API must be maintained as the database and map data evolve.

### Maintenance Checklist

- Review data accuracy and source references.
- Update outdated resource and creature records.
- Verify location coordinates before changing their accuracy classification.
- Check database migrations before deployment.
- Review endpoint behavior when database fields change.
- Keep frontend API modules synchronized with backend responses.
- Monitor API and database errors.
- Update this documentation when endpoints or response structures change.

### Future Improvements

The following features are not part of the initial API:

- User authentication.
- Cloud-synchronized custom markers.
- Administrative data management.
- Automated community data imports.
- Public marker sharing.
- API versioning, such as `/api/v1`.

These features should be introduced only when their requirements and security implications are defined.

---

## 14. Known Limitations and Unresolved Decisions

1. The final Subnautica map image has not yet been selected.
2. Map calibration values must be established using verified reference locations.
3. A reliable conversion between the game's Y coordinate and displayed depth must be established.
4. Some resource and creature records may only have regional location information.
5. The initial dataset will be small and expanded through verified sources.
6. Custom markers are stored locally and will not synchronize between devices.
7. API pagination and sorting behavior must be finalized during implementation.

These limitations must remain visible during development so approximate or incomplete data is not presented as verified information.