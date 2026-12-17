# FROM node 14.21.3-bullseye-slim
FROM node@sha256:0f5b374fae506741ff14db84daff2937ae788e88fb48a6c66d15de5ee808ccd3

RUN sed -i 's|http://deb.debian.org/debian|http://archive.debian.org/debian|g; s|http://security.debian.org/debian-security|http://archive.debian.org/debian-security|g' /etc/apt/sources.list /etc/apt/sources.list.d/* 2>/dev/null || true && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until && apt-get update && apt-get install --yes --no-install-recommends wget git apt-transport-https ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /home/root/tornado-cli

ENV GIT_REPOSITORY=https://tornado-cli.sources.tornadocash.eth.limo
ENV GIT_COMMIT_HASH=HEAD

RUN git clone $GIT_REPOSITORY . && \
  git checkout $GIT_COMMIT_HASH

RUN npm ci

RUN npm install -g pkg@5.8.1

RUN node scripts/createDeterministicExecutable.js