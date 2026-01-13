FROM node:20-alpine

# Install system dependencies including FFmpeg
RUN apk update && apk add --no-cache \
    python3 \
    make \
    g++ \
    ffmpeg \
    ca-certificates

# Set working directory
WORKDIR /app

# Install n8n globally
RUN npm install -g n8n

# Expose the port that n8n listens on
EXPOSE 5678

# Start n8n
CMD ["n8n", "start"]
