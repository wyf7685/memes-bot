import os
import nonebot
from nonebot.adapters.onebot.v11 import Adapter

config = {
    "driver": "~httpx+~websockets",
    "command_start": ["", "/"],
    "localstore_use_cwd": True,
    "meme_generator_base_url": os.environ.get("MEME_GENERATOR_BASE_URL"),
    "onebot_ws_urls": [os.environ.get("ONEBOT_WS_URL", "ws://localhost:8080")],
}

nonebot.init(_env_file=None, **config)
nonebot.get_driver().register_adapter(Adapter)
nonebot.load_from_toml("pyproject.toml")

if __name__ == "__main__":
    nonebot.run()
