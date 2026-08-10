# --- Stage 1: Build the application ---
FROM node:22-alpine AS builder
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm ci

# Copy the rest of the application files and build
COPY . .
RUN npm run build

# --- Stage 2: Serve the built static files ---
FROM nginx:1.27-alpine
WORKDIR /usr/share/nginx/html

# Clean the default NGINX public files
RUN rm -rf ./*

# Copy the built 'dist' folder from the builder stage
COPY --from=builder /app/dist .

# Expose port 80 for the web server
EXPOSE 80

# Start NGINX
CMD ["nginx", "-g", "daemon off;"]
