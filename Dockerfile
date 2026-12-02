FROM ubuntu:24.04 AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

# Match the project's local Zola version.
RUN curl -fsSL https://github.com/getzola/zola/releases/download/v0.23.6/zola-v0.23.6-x86_64-unknown-linux-gnu.tar.gz \
    | tar -xz -C /usr/local/bin zola

WORKDIR /build
COPY . .

# Override the original site's /dasl base URL without changing site sources.
ARG BASE_URL=https://tda-training.fredhutch.org
RUN zola build --base-url "$BASE_URL" --output-dir /site \
    && test -f /site/index.html

FROM nginx:1.27

RUN rm -rf /usr/share/nginx/html/*
COPY --from=build /site/ /usr/share/nginx/html/

EXPOSE 80
