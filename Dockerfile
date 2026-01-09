FROM ubuntu:latest

WORKDIR /app

COPY app/main.sh /app/main.sh

# Install dependencies + convert line endings + give execute permission
RUN apt-get update && \
    apt-get install -y dos2unix curl wget nano iputils-ping && \
    dos2unix /app/main.sh && \
    chmod +x /app/main.sh && \
    rm -rf /var/lib/apt/lists/*

CMD ["/app/main.sh"]
