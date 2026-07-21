from fastapi import FastAPI
import asyncio
from bs4 import BeautifulSoup
import httpx
from contextlib import asynccontextmanager

dovizler = {
    "dolar": "",
    "euro": "",
    "sterlin": ""
}

HEADERS = {
    "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/115.0.0.0 Safari/537.36"
}

URLS = {
    "dolar": "https://www.bloomberght.com/doviz/dolar",
    "euro": "https://www.bloomberght.com/doviz/euro",
    "sterlin": "https://www.bloomberght.com/doviz/ingiliz-sterlini"
}

async def dovizbak():
    async with httpx.AsyncClient() as client:
        while True:
            try:
                for isim, url in URLS.items():
                    response = await client.get(url, headers=HEADERS)
                    soup = BeautifulSoup(response.text, "html.parser")
                    hedef = soup.find(class_="bid")
                    if hedef:
                        dovizler[isim] = hedef.text.strip()
                        
            except Exception as e:
                print(f"Veri çekilirken hata oluştu: {e}")
            await asyncio.sleep(5)

@asynccontextmanager
async def lifespan(app: FastAPI):
    task = asyncio.create_task(dovizbak())
    yield
    task.cancel()

app = FastAPI(lifespan=lifespan)

@app.get("/doviz/{isim}")
async def yazdir(isim: str):
    cikti = dovizler.get(isim, "Bu döviz birimi bulunamadı")
    return {"doviz": isim, "kur": cikti}