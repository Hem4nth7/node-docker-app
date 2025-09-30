# Use Node.js LTS (modern version instead of old 4.0.0)
FROM node:18

# Set working directory
WORKDIR /app

# Copy package.json & install dependencies
COPY package*.json ./
RUN npm install

# Copy rest of the app
COPY . .

# Expose port (check index.js, usually 8080 or 5000)
EXPOSE 5000

# Run the app
CMD ["npm", "start"]
