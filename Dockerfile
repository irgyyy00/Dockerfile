FROM debian:12-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates git bash nano tmux procps \
    && rm -rf /var/lib/apt/lists/*
RUN ARCH=$(uname -m) && curl -fsSL -o /usr/local/bin/ttyd \
    https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.${ARCH} \
    && chmod +x /usr/local/bin/ttyd
RUN curl -fsSL https://antigravity.google/cli/install.sh -o /tmp/install.sh \
    && bash /tmp/install.sh \
    && rm /tmp/install.sh
ENV PATH="/root/.local/bin:/root/.antigravity/bin:${PATH}"
EXPOSE 8080
CMD ["ttyd", "-W", "-d", "7", "-p", "8080", "-i", "0.0.0.0", "sh"]
