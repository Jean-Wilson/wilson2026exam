# Lightweight Node.js image
FROM node:22-alpine

# Production environment
ENV NODE_ENV=production

# Application directory
WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install production dependencies only
RUN npm ci --omit=dev

# Copy application source code
COPY . .

# Application port
EXPOSE 3000

# Start the application
CMD ["node", "server.js"]
