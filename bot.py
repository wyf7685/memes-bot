import os
import nonebot
from nonebot.adapters.milky import Adapter

config = {
    "driver": "~httpx+~websockets",
    "command_start": ["", "/"],
    "localstore_use_cwd": True,
    "meme_generator_base_url": os.environ.get("MEME_GENERATOR_BASE_URL"),
    # "onebot_ws_urls": [os.environ.get("ONEBOT_WS_URL", "ws://localhost:8080")],
    "milky_clients": [
        {
            "host": os.environ.get("MILKY_HOST", "localhost"),
            "port": int(os.environ.get("MILKY_PORT", 8080)),
            "access_token": os.environ.get("MILKY_ACCESS_TOKEN"),
        }
    ],
}

nonebot.init(_env_file=None, **config)
nonebot.get_driver().register_adapter(Adapter)
nonebot.load_plugin("nonebot_plugin_memes_api")
nonebot.load_plugins("src/plugins")

if __name__ == "__main__":
    nonebot.run()
