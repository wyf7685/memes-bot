FROM ghcr.io/astral-sh/uv:python3.13-bookworm-slim AS venv

WORKDIR /app

RUN echo 'Types: deb\nURIs: https://mirrors.tuna.tsinghua.edu.cn/debian\nSuites: bookworm bookworm-updates\nComponents: main contrib non-free non-free-firmware' > /etc/apt/sources.list.d/debian.sources && \
    echo 'Types: deb\nURIs: https://mirrors.tuna.tsinghua.edu.cn/debian-security\nSuites: bookworm-security\nComponents: main contrib non-free non-free-firmware' >> /etc/apt/sources.list.d/debian.sources && \
    apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates

RUN --mount=type=cache,target=/root/.cache/uv \
    --mount=type=bind,source=uv.lock,target=uv.lock \
    --mount=type=bind,source=pyproject.toml,target=pyproject.toml \
    UV_LINK_MODE=copy uv sync --locked --no-dev --default-index https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple

FROM ghcr.io/astral-sh/uv:python3.13-bookworm-slim AS app

WORKDIR /app

ENV TZ=Asia/Shanghai \
    LANG=zh_CN.UTF-8 \
    LANGUAGE=zh_CN.UTF-8 \
    LC_ALL=zh_CN.UTF-8

ADD bot.py pyproject.toml uv.lock /app/

ENV PYTHONPATH=/app \
    APP_MODULE=bot:app \
    MAX_WORKERS=1 \
    UV_LINK_MODE=copy

COPY --from=venv /app/.venv /app/.venv

VOLUME [ "/app/config", "/app/data", "/app/src" ]
CMD [ "uv", "run", "bot.py" ]
