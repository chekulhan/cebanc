
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    curl \
    git \
    ca-certificates \
    build-essential \
    clang-18 \
    lld-18 \
    && rm -rf /var/lib/apt/lists/*

# Install Blood inside Linux
RUN curl -fsSL https://blood-lang.org/install.sh -o /tmp/install.sh \
    && sh /tmp/install.sh \
    && rm /tmp/install.sh

ENV PATH="/root/.blood/bin:${PATH}"

WORKDIR /workspace

CMD ["sleep", "infinity"]
