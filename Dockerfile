# Step 1: Start from an official Python image
# "slim" means a minimal Linux + Python, no extras
# Think of this as: "give me a clean machine with Python 3.11 already installed"
FROM python:3.11-slim

# Step 2: Set a working directory inside the container
# All future commands will run from /app
# Think of it as: cd /app (but the folder gets created too)
WORKDIR /app

# Step 3: Copy requirements.txt into the container first
# WHY first? Docker caches each step. If your code changes
# but requirements.txt doesn't, Docker skips the pip install.
# That makes rebuilds much faster.
COPY requirements.txt .

# Step 4: Install dependencies
# --no-cache-dir keeps the image smaller (no pip cache stored)
RUN pip install --no-cache-dir -r requirements.txt

# Step 5: Copy your script into the container
COPY simple_api.py .

# Step 6: The command to run when the container starts
CMD ["python", "simple_api.py"]