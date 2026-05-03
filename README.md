# DRF Docker Demo

A simple Django REST Framework (DRF) application for managing notes, fully containerized with Docker and Docker Compose. This project demonstrates how to set up a DRF API with PostgreSQL database using Docker for easy development and deployment.

## Features

- **Django REST Framework**: Provides a powerful and flexible toolkit for building Web APIs.
- **PostgreSQL Database**: Robust relational database for data persistence.
- **Docker Containerization**: Ensures consistent environments across development, testing, and production.
- **Health Checks**: Database health checks ensure services start in the correct order.
- **Volume Persistence**: Database data persists across container restarts.

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Quick Start

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd drf-docker-demo
   ```

2. **Set up environment variables**:
   ```bash
   cp .env.example .env
   ```
   Edit `.env` if needed to customize database credentials or Django settings.

3. **Build and run the application**:
   ```bash
   docker-compose up --build
   ```

4. **Access the application**:
   - API: http://localhost:8000/api/notes/
   - Admin panel: http://localhost:8000/admin/
   - Database: Accessible on localhost:5433 (for external tools)

## API Endpoints

The API provides full CRUD operations for notes:

- `GET /api/notes/` - List all notes
- `POST /api/notes/` - Create a new note
- `GET /api/notes/{id}/` - Retrieve a specific note
- `PUT /api/notes/{id}/` - Update a specific note
- `DELETE /api/notes/{id}/` - Delete a specific note

### Example API Usage

Create a note:
```bash
curl -X POST http://localhost:8000/api/notes/ \
  -H "Content-Type: application/json" \
  -d '{"title": "My Note", "content": "This is my note content."}'
```

List notes:
```bash
curl http://localhost:8000/api/notes/
```

## Docker Commands

### Development

- **Start services**: `docker-compose up`
- **Start in background**: `docker-compose up -d`
- **Stop services**: `docker-compose down`
- **Rebuild and start**: `docker-compose up --build`
- **View logs**: `docker-compose logs`
- **View logs for specific service**: `docker-compose logs web` or `docker-compose logs db`

### Database Management

- **Run Django migrations**: `docker-compose exec web python manage.py migrate`
- **Create superuser**: `docker-compose exec web python manage.py createsuperuser`
- **Access database shell**: `docker-compose exec db psql -U notesuser -d notesdb`

### Cleanup

- **Remove containers and volumes**: `docker-compose down -v`
- **Remove images**: `docker-compose down --rmi all`

## Project Structure

```
drf-docker-demo/
├── config/                 # Django project settings
├── notes/                  # Django app for notes
├── templates/              # Django templates
├── Dockerfile              # Docker image definition
├── docker-compose.yml      # Multi-container setup
├── requirements.txt        # Python dependencies
├── .env.example            # Environment variables template
└── README.md               # This file
```

## Environment Variables

The application uses the following environment variables (defined in `.env`):

- `POSTGRES_DB`: PostgreSQL database name
- `POSTGRES_USER`: PostgreSQL username
- `POSTGRES_PASSWORD`: PostgreSQL password
- `DB_NAME`: Django database name (same as POSTGRES_DB)
- `DB_USER`: Django database user (same as POSTGRES_USER)
- `DB_PASSWORD`: Django database password (same as POSTGRES_PASSWORD)
- `DB_HOST`: Database host (service name in docker-compose)
- `DB_PORT`: Database port
- `SECRET_KEY`: Django secret key
- `DEBUG`: Django debug mode

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with Docker
5. Submit a pull request

## License

This project is licensed under the MIT License.
