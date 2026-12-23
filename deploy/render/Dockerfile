# Use a lightweight Ubuntu image
FROM ubuntu:24.04

# Prevent interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies: g++, cmake, python3, pip, git, wget
RUN apt-get update && apt-get install -y \
    g++ \
    cmake \
    python3 \
    python3-pip \
    git \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy the entire eryndov repository into the container
COPY . /app/eryndov

# Copy NNUE weights before compiling
RUN mkdir -p /app/eryndov/data/neuralNets && cp /app/eryndov/eryndov.nnue /app/eryndov/data/neuralNets/eryndov.nnue

# Compile the C++ Engine
WORKDIR /app/eryndov
RUN mkdir -p build && cd build && rm -rf * && cmake .. && make -j4
RUN rm -f /app/eryndov/Eryndov && cp /app/eryndov/eryndov /app/eryndov/Eryndov && chmod +x /app/eryndov/Eryndov
RUN cp /app/eryndov/eryndov /app/eryndov/Eryndov && chmod +x /app/eryndov/Eryndov
# Clone the official Lichess Bot
WORKDIR /app
RUN git clone https://github.com/lichess-bot-devs/lichess-bot.git

# Install Lichess Bot dependencies
WORKDIR /app/lichess-bot
RUN ls
RUN cat requirements.txt
RUN pip --version
RUN sed -i 's/chess~=2.0/chess>=1.10,<2.0/' requirements.txt && pip3 install --break-system-packages --no-cache-dir -r requirements.txt
# Install Flask for our dummy web server to keep Render happy
RUN pip3 install --break-system-packages Flask 
# chess PyYAML requests backoff rich

# Copy our custom Render setup files into the bot directory
RUN cp /app/eryndov/deploy/render/config.yml /app/lichess-bot/config.yml
RUN cp /app/eryndov/deploy/render/keep_alive.py /app/lichess-bot/keep_alive.py
RUN cp /app/eryndov/deploy/render/start.sh /app/lichess-bot/start.sh
# Make start script executable
RUN chmod +x /app/lichess-bot/start.sh

# Command to run when the container starts
CMD ["./start.sh"]
