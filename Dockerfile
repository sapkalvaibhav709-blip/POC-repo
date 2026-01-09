FROM ubuntu:22.04

# Install basic packages
RUN apt-get update && apt-get install -y dos2unix
RUN dos2unix /app/main.sh
    curl \
    wget \
    nano \
    iputils-ping \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy application files
COPY app/main.sh /app/main.sh

# Make your script executable
RUN chmod +x /app/main.sh

# Default command
CMD ["/app/main.sh"]