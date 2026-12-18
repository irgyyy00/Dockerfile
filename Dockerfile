FROM debian:12-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates git bash nano tmux procps \
    && rm -rf /var/lib/apt/lists/*
RUN ARCH=$(uname -m) && curl -fsSL -o /usr/local/bin/ttyd \
    https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.${ARCH} \
    && chmod +x /usr/local/bin/ttyd
RUN curl -fsSL https://antigravity.google/cli/install.sh | bash
ENV PATH="/root/.local/bin:/root/.antigravity/bin:${PATH}"
EXPOSE 8080
CMD ["sh","-c","ttyd -W -p 8080 -c \"$TTYD_USER:$TTYD_PASS\" tmux new-session -A -s main"]
