
FROM ghcr.io/lichess-bot-devs/lichess-bot:latest

# Reuse your already compiled Raspberry Pi engine
COPY --from=eryndov:rpi4 /app/Eryndov /lichess-bot/config/Eryndov
COPY --from=eryndov:rpi4 /app/eryndov.nnue /lichess-bot/config/eryndov.nnue

RUN chmod +x /lichess-bot/config/Eryndov

WORKDIR /lichess-bot
