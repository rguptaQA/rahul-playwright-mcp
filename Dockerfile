# Dockerfile for Playwright TypeScript project
FROM mcr.microsoft.com/playwright:v1.43.1-focal

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package.json package-lock.json* ./
RUN npm install

# Copy the rest of the project files
COPY . .

# Expose any required ports (optional, e.g., 9323 for Playwright report server)
# EXPOSE 9323

# Default command (can be overridden)
CMD ["npx", "playwright", "test"]
