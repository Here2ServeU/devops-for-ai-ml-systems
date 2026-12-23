"""The counter: other programs ask the model here. Run: uvicorn serve:app --app-dir src --port 8000"""
from typing import Literal

from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field

import pandas as pd
from shelter import MODEL_FILE, load_model, to_clues

app = FastAPI(title="Pet Shelter Helper")
saved = load_model() if MODEL_FILE.exists() else None


class Pet(BaseModel):
    """The order form. FastAPI refuses any request that doesn't fit it."""
    age_years: float = Field(ge=0, le=40)
    kind: Literal["dog", "cat", "rabbit", "bird"]
    size: Literal["small", "medium", "large"]
    house_trained: Literal["yes", "no"]


def chance_adopted_soon(pet):
    """One pet in, one number from 0 to 1 out."""
    clues = to_clues(pd.DataFrame([pet.model_dump()]))
    clues = clues.reindex(columns=saved["columns"], fill_value=0)   # same columns, same order as training
    return round(float(saved["model"].predict_proba(clues)[0][1]), 3)


@app.get("/health")
def health():
    """Alive? Is the program running at all?"""
    return {"status": "ok"}


@app.get("/ready")
def ready():
    """Ready? Is the model loaded, so it can answer?"""
    if saved is None:
        raise HTTPException(status_code=503, detail="no model yet: run python3 src/train.py")
    return {"status": "ready"}


# Mission 3: the /predict door
@app.post("/predict")
def predict(pet: Pet):
    if saved is None:
        raise HTTPException(status_code=503, detail="no model yet")
    chance = chance_adopted_soon(pet)
    return {"adopted_soon": chance >= 0.5, "chance": chance}
