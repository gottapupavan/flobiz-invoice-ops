# Use a lightweight Linux base image
FROM python:3.9-slim

# Set working directory inside container
WORKDIR /app

# Copy files from your laptop to the container
COPY . .

# Install dependencies inside the container
RUN pip install -r requirements.txt

# Expose the port
EXPOSE 5000

# Command to run the app
CMD ["python", "app.py"]