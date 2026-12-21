# Stage 1: Build the C++ Eryndov engine
FROM ubuntu:22.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    g++ \
    cmake \
    make \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY . .

RUN mkdir -p build && cd build && cmake -DCMAKE_BUILD_TYPE=Release .. && make -j$(nproc) Eryndov

# Stage 2: Lightweight lichess-bot runtime
FROM ghcr.io/lichess-bot-devs/lichess-bot:latest

COPY --from=builder /src/Eryndov /lichess-bot/config/Eryndov
COPY --from=builder /src/eryndov.nnue /lichess-bot/config/eryndov.nnue
COPY deploy/fly/config.yml /lichess-bot/config.yml
COPY deploy/fly/start.sh /lichess-bot/start.sh

RUN chmod +x /lichess-bot/config/Eryndov /lichess-bot/start.sh

WORKDIR /lichess-bot
CMD ["./start.sh"]
