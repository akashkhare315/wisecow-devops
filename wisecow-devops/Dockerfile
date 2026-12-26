FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y fortune-mod fortunes-min cowsay netcat-openbsd

# cowsay and fortune are installed in /usr/games
ENV PATH="/usr/games:$PATH"

RUN useradd -m wisecow
WORKDIR /app
COPY wisecow.sh .
RUN chmod +x wisecow.sh && chown -R wisecow /app
USER wisecow

EXPOSE 4499
CMD ["./wisecow.sh"]
