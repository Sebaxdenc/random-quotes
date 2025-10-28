# URLS Entrega
Repositorio: https://github.com/Sebaxdenc/random-quotes

Imagen Docker Hub: sebasmedch/random-quotes

	run: docker run -p 8080:8080 sebasmedch/random-quotes:latest
	
	docker pull sebasmedch/random-quotes
	
	https://hub.docker.com/r/sebasmedch/random-quotes
	

# Random Quotes API

Educational Express service that serves random quotes and demonstrates Docker & Docker Swarm deployment.

## 📖 Description

This is a simple REST API built with Node.js and Express that provides inspirational programming and life quotes. The project is designed for educational purposes to demonstrate modern web development practices, containerization with Docker, and orchestration with Docker Swarm. It includes practical examples of scaling applications across multiple container replicas.

## 🚀 Features

- **Random Quote Endpoint**: Get a random inspirational quote
- **All Quotes**: Retrieve all available quotes
- **Quote by ID**: Get a specific quote by its ID
- **RESTful API**: Clean and simple REST endpoints
- **Docker Ready**: Containerized for easy deployment
- **Docker Swarm Support**: Ready for orchestration and scaling
- **Load Balancing**: Demonstrated with multiple service replicas
- **Production Ready**: Optimized Dockerfile with proper ignore files
- **Lightweight**: Minimal dependencies for optimal performance

## 📋 Prerequisites

- Node.js >= 20.0.0
- npm (comes with Node.js)
- Docker (optional, for containerization)

## 🛠️ Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd random-quotes
```

2. Install dependencies:
```bash
npm install
```

## 🎯 Available Scripts

### Development Scripts

- **`npm start`**
  - Starts the production server
  - Runs: `node src/server.js`
  - Use this for production deployment

- **`npm run dev`**
  - Starts the development server with auto-restart
  - Runs: `nodemon src/server.js`
  - Automatically restarts when files change
  - Perfect for development workflow

### Maintenance Scripts

- **`npm run lint`**
  - Code linting (currently placeholder)
  - Runs: `echo "No linter configured" && exit 0`
  - Future: Will run ESLint or similar tool

- **`npm test`**
  - Run test suite (currently placeholder)
  - Runs: `echo "No tests yet" && exit 0`
  - Future: Will run Jest or similar testing framework

## 🌐 API Endpoints

### Base URL
```
http://localhost:3000
```

### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/` | API information and available endpoints |
| `GET` | `/quotes` | Get all quotes with count |
| `GET` | `/quotes/random` | Get a random quote |
| `GET` | `/quotes/:id` | Get quote by specific ID (1-10) |

### Example Responses

#### GET `/`
```json
{
  "status": "ok",
  "message": "Welcome to the Random Quotes API",
  "endpoints": {
    "random": "/quotes/random",
    "all": "/quotes",
    "byId": "/quotes/:id"
  }
}
```

#### GET `/quotes/random`
```json
{
  "id": 3,
  "text": "Continuous improvement is better than delayed perfection.",
  "author": "Mark Twain"
}
```

#### GET `/quotes`
```json
{
  "count": 10,
  "data": [
    {
      "id": 1,
      "text": "The best way to predict the future is to invent it.",
      "author": "Alan Kay"
    }
    // ... more quotes
  ]
}
```

## 🚀 Quick Start

1. **Development Mode** (recommended for development):
```bash
npm run dev
```

2. **Production Mode**:
```bash
npm start
```

3. **Test the API**:
```bash
# Get a random quote
curl http://localhost:3000/quotes/random

# Get all quotes
curl http://localhost:3000/quotes

# Get specific quote
curl http://localhost:3000/quotes/1
```

## 🐳 Docker Usage

### Single Container Deployment

#### Build the image:
```bash
docker build -t random-quotes .
```

#### Run the container:
```bash
docker run -p 3000:3000 random-quotes
```

#### Using Docker Compose:
```bash
docker-compose up
```

### 🔄 Docker Swarm Deployment

This project includes full Docker Swarm support for production-scale deployments with load balancing and high availability.

#### Initialize Docker Swarm:
```bash
# Initialize Swarm mode (run once on manager node)
docker swarm init
```

#### Deploy as a Service:
```bash
# Build and tag the image
docker build -t random-quotes .

# Create a service with 3 replicas
docker service create \
  --name random-quotes-service \
  --replicas 3 \
  --publish 3000:3000 \
  random-quotes

# Alternative: Update existing service
docker service update --replicas 3 random-quotes-service
```

#### Monitor the Service:
```bash
# Check service status
docker service ls

# View service details
docker service ps random-quotes-service

# Check service logs
docker service logs random-quotes-service

# Real-time log monitoring
docker service logs -f random-quotes-service
```

#### Scale the Service:
```bash
# Scale up to 5 replicas
docker service scale random-quotes-service=5

# Scale down to 2 replicas
docker service scale random-quotes-service=2
```

#### Test Load Balancing:
```bash
# Make multiple requests to see load balancing in action
for i in {1..10}; do
  curl http://localhost:3000/quotes/random
  echo ""
done
```

#### Cleanup:
```bash
# Remove the service
docker service rm random-quotes-service

# Leave swarm mode (if needed)
docker swarm leave --force
```

### 🎯 Docker Swarm Benefits Demonstrated

- **High Availability**: Service continues running even if individual containers fail
- **Load Balancing**: Requests are automatically distributed across replicas  
- **Scalability**: Easy horizontal scaling up or down
- **Rolling Updates**: Zero-downtime deployments
- **Service Discovery**: Built-in DNS resolution for service names

## 📁 Project Structure

```
random-quotes/
├── src/
│   ├── app.js          # Express app configuration and routes
│   ├── quotes.js       # Quotes data collection and utilities
│   └── server.js       # Server entry point and startup
├── .dockerignore       # Docker build exclusions
├── .gitignore          # Git tracking exclusions  
├── Dockerfile          # Container image definition
├── package.json        # NPM dependencies and scripts
├── package-lock.json   # Dependency lock file
└── README.md          # Project documentation
```

### Key Files Explained

- **`.dockerignore`**: Excludes unnecessary files from Docker build context (node_modules, .git, etc.)
- **`.gitignore`**: Prevents tracking of generated files, dependencies, and environment-specific files
- **`Dockerfile`**: Multi-stage build optimized for Node.js 20 with Alpine Linux base
- **`src/quotes.js`**: Contains 10 inspirational programming quotes with utility functions
- **`src/app.js`**: Express application with 4 REST endpoints and proper error handling
- **`src/server.js`**: Server initialization with configurable port and startup logging

## 🔧 Configuration

### Environment Variables

The application uses the following environment variables:

- `PORT`: Server port (default: 3000)

#### Local Development:
```bash
export PORT=8080
npm start
```

#### Docker Environment:
```bash
docker run -p 8080:8080 -e PORT=8080 random-quotes
```

#### Docker Swarm Environment:
```bash
docker service create \
  --name random-quotes-service \
  --replicas 3 \
  --publish 8080:8080 \
  --env PORT=8080 \
  random-quotes
```

### Docker Build Optimization

The project includes optimized Docker configuration:

- **Base Image**: `node:20-alpine` for minimal size
- **Multi-stage Build**: Efficient layer caching
- **Production Dependencies**: Only production packages in final image
- **Security**: Non-root user execution
- **Performance**: Proper npm cache utilization

## 👤 Author

**Sebastian Andres Medina Cabezas**
- Email: samedinac@eafit.edu.co

## 📄 License

This project is licensed under the ISC License.

## 🏷️ Keywords

- Express
- Docker
- Tutorial
- REST API
- Node.js
- Educational

## 🎓 Educational Objectives

This project demonstrates the following concepts:

### ✅ Completed Implementations

- **RESTful API Design**: Clean endpoints with proper HTTP methods
- **Node.js Best Practices**: Modular code structure and error handling  
- **Docker Containerization**: Optimized multi-stage Dockerfile
- **Docker Swarm Orchestration**: Service deployment and scaling
- **Load Balancing**: Automatic request distribution across replicas
- **Development Workflow**: Hot-reload development vs production builds
- **Project Organization**: Proper file structure and documentation

### 🛠️ Technical Skills Covered

- Express.js application development
- Docker image building and optimization
- Container orchestration with Docker Swarm
- Service scaling and management
- Load balancing verification
- Development vs production configurations
- Git workflow and version control setup

## 🚧 Future Enhancements

### Code Quality & Testing
- [ ] Add ESLint configuration
- [ ] Implement comprehensive test suite with Jest
- [ ] Add code coverage reporting
- [ ] Implement CI/CD pipeline

### Application Features  
- [ ] Add more quotes to the collection
- [ ] Implement quote categories and filtering
- [ ] Add database support (MongoDB/PostgreSQL)
- [ ] API rate limiting and throttling
- [ ] Authentication and authorization system
- [ ] Request/response logging and analytics

### Infrastructure & DevOps
- [ ] Kubernetes deployment manifests
- [ ] Helm charts for easy deployment
- [ ] Monitoring with Prometheus and Grafana
- [ ] Health check endpoints
- [ ] Swagger/OpenAPI documentation
- [ ] Docker Compose for multi-service setup
- [ ] Production-ready logging configuration
