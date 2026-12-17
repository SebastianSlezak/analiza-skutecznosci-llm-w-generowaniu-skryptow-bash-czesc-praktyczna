FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      bash coreutils procps findutils grep gawk sed bc shellcheck \
      git ca-certificates curl jq \
    && git clone --depth 1 --branch v1.11.1 https://github.com/bats-core/bats-core.git /tmp/bats \
    && /tmp/bats/install.sh /usr/local \
    && rm -rf /tmp/bats /var/lib/apt/lists/*

# Obraz ubuntu:24.04 ma juz uzytkownika "ubuntu" (UID 1000) - nieuprzywilejowany
USER ubuntu
WORKDIR /work
CMD ["bats", "--version"]
