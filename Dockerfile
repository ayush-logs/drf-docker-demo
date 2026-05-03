# Start from an official Python image (slim = smaller size)
FROM python:3.11-slim

# Set the working directory inside the container
# All subsequent commands run from here
WORKDIR /app

# Copy requirements first (separate layer = faster rebuilds when only code changes)
COPY requirements.txt .

# Install dependencies inside the container
RUN pip install --no-cache-dir -r requirements.txt

# Now copy the rest of your project files
COPY . .

# Expose port 8000 so Docker knows the app runs here
EXPOSE 8000

# Command that runs when the container starts
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
#                                          ↑ 0.0.0.0 means "accept connections from outside the container"
#                                            (localhost would only accept internal connections)