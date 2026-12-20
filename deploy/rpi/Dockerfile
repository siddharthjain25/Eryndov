# --- Build stage ---
FROM ubuntu:22.04 AS builder
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY . .

RUN cmake -S . -B build -DTARGET_ARCH=aarch64-rpi4 -DCMAKE_BUILD_TYPE=Final \
    && cmake --build build --target Eryndov -j$(nproc)

# --- Runtime stage ---
FROM ubuntu:22.04
WORKDIR /app
COPY --from=builder /src/Eryndov /app/Eryndov
COPY --from=builder /src/eryndov.nnue /app/eryndov.nnue

CMD ["/app/Eryndov"]