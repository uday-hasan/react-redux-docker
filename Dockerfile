# Use Ubuntu base image
FROM ubuntu:24.04

# Install dependencies
RUN apt update && apt install -y curl unzip && rm -rf /var/lib/apt/lists/*

# Install Bun
RUN curl -fsSL https://bun.sh/install | bash

# Set Bun to PATH
ENV PATH="/root/.bun/bin:${PATH}"

# Create working directory
WORKDIR /home/react-redux

# Copy package files first (better caching)
COPY package.json bun.lockb ./

# Install dependencies
RUN bun install

# Copy the rest of the project
COPY . .

# Expose Vite dev port
EXPOSE 5173

# Default command (start dev server with --host to listen on 0.0.0.0)
CMD ["bun", "run", "dev", "--", "--host"]