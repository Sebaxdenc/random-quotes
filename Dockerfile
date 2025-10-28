# Use Node.js 20 with Alpine Linux for a lightweight base image
FROM node:20-alpine AS base

# Set the working directory inside the container
# All subsequent commands will be run from this directory
WORKDIR /usr/src/app

# Copy package.json and package-lock.json (if available)
# This is done before copying the rest of the code to leverage Docker layer caching
# If dependencies don't change, Docker will reuse this layer
COPY package*.json ./

# Install production dependencies only
# --omit=dev excludes devDependencies (like nodemon)
# Using npm install instead of npm ci due to lockfile version compatibility
RUN npm install --omit=dev --no-package-lock 

# Copy the rest of the application source code
# This is done after installing dependencies to optimize build cache
COPY . .

# Set Node.js environment to production
# This optimizes Node.js performance and disables development features
ENV NODE_ENV=production

# Expose port 3000 to make it available for port mapping
# This doesn't actually publish the port, just documents which port the app uses
EXPOSE 3000

# Define the command to run the application
# Uses the production server entry point
CMD ["node", "src/server.js"]