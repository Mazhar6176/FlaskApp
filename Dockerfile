
# Use an official Python image
FROM python:3.14-slim

# Set the working directory inside the container
WORKDIR /app

# Prevent Python from writing bytecode files
ENV PYTHONDONTWRITEBYTECODE=1

# Display Python logs immediately
ENV PYTHONUNBUFFERED=1

# Copy requirements first
COPY requirements.txt .

# Install application dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy the Flask application
COPY . .

# Expose the application port
EXPOSE 8000

# Start Flask using Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "app:app"]
