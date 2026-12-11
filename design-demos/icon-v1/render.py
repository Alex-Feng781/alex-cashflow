"""把 src/*.html 逐个渲成 1024×1024 PNG。"""
import sys
from pathlib import Path
from playwright.sync_api import sync_playwright

base = Path(__file__).resolve().parent
out = base
srcs = sorted((base / "src").glob("*.html"))

with sync_playwright() as p:
    browser = p.chromium.launch()
    page = browser.new_page(viewport={"width": 1024, "height": 1024},
                            device_scale_factor=1)
    for f in srcs:
        page.goto(f.as_uri())
        page.wait_for_timeout(120)
        dest = out / (f.stem + ".png")
        page.screenshot(path=str(dest))
        print("wrote", dest)
    browser.close()
