# memes-bot

[![python](https://img.shields.io/badge/python-3.13-blue?logo=python&logoColor=edb641)](https://www.python.org/)
[![uv](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/uv/main/assets/badge/v0.json)](https://github.com/astral-sh/uv)

memes component of [Bot7685](https://github.com/wyf7685/Bot7685)

## 容器镜像

`master` 上的源码、依赖或构建配置变更会发布 `ghcr.io/wyf7685/memes-bot`（`linux/amd64`）。也可在 Actions 选择 `master` 手动发布，勾选 `no_cache` 强制重建。通过 `sha-<commit>`、`build-<run_id>-<run_attempt>` 或 `latest` 查找版本，部署时使用任务摘要中的 `@sha256:…` 引用。

镜像内置 Python 3.14、入口和插件。通过 `env_file` 注入 `MILKY_HOST`、`MILKY_PORT`、`MILKY_ACCESS_TOKEN` 和 `MEME_GENERATOR_BASE_URL`，持久化 `/app/data`。表情生成服务独立部署。不要挂载源码或覆盖 `/app`。

```bash
docker build --platform linux/amd64 -t memes-bot:local .
```
