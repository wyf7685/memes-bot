FROM ghcr.io/astral-sh/uv:latest@sha256:63f073253f2826c7776cfd6072c08003422c4ada0ed87c7edc734ad2358f2c7f AS uv
FROM python:3.14-slim-bookworm@sha256:4d84f2ac464feeb211ba2fdc3e8766446938404b01ab71b16171404119d20b85 AS python-base

FROM python-base AS venv
WORKDIR /build
COPY pyproject.toml uv.lock ./
RUN --mount=type=cache,target=/root/.cache/uv \
    --mount=type=bind,from=uv,source=/uv,target=/bin/uv \
    UV_PROJECT_ENVIRONMENT=/opt/venv uv sync --locked --no-dev --link-mode copy

FROM python-base AS app
WORKDIR /app
ENV TZ=Asia/Shanghai \
    VIRTUAL_ENV=/opt/venv \
    PATH="/opt/venv/bin:$PATH"

COPY --from=venv /opt/venv /opt/venv
COPY bot.py ./
COPY src/ ./src/

ENTRYPOINT ["python3", "bot.py"]
