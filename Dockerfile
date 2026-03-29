# Use the official Python 3.12 slim image as the base
FROM python:3.12-slim

# Set the working directory in the container
WORKDIR /app

# Copy the requirements file into the container at /app
COPY requirements.txt .

# Install any needed packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the entire 'app' directory into the container at /app
# This assumes your main application code (e.g., main.py) is within an 'app' directory
COPY app /app

# Expose port 8000 for the application
EXPOSE 8000

# Run the uvicorn server
# The application is expected to be at 'app.main:app'
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
