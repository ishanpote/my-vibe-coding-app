# Use the official Python lightweight base image
FROM python:3.11-slim

# Prevent Python from writing .pyc files to disk and enable unbuffered logging
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set the working directory in the container
WORKDIR /app

# Copy dependency definition first to leverage Docker layer caching
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application files
COPY . .

# Expose the default Google Cloud Run port (8080)
EXPOSE 8080

# Start the web service using Gunicorn.
# Cloud Run sets the PORT env variable dynamically. Gunicorn binds to it.
# We configure 1 worker with 8 threads for a lightweight, concurrent setup.
# Timeout is set to 0 to hand off request-timeout scaling to Cloud Run.
CMD exec gunicorn --bind 0.0.0.0:$PORT --workers 1 --threads 8 --timeout 0 app:app
