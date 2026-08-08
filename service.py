#!/usr/bin/env python3
from fastapi import FastAPI

app = FastAPI(title="Profit Widget")

@app.get("/health")
def health(): return {"ok": True, "service": "profit-widget"}
