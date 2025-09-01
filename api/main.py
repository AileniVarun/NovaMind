# simple FastAPI app for quick demo
from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(title="Gemini Recommender - Mock API")

class RecRequest(BaseModel):
    user_id: str
    k: int = 10

@app.get("/health")
def health():
    return {"status": "ok"}

@app.post("/v1/recommendations")
def recommend(req: RecRequest):
    # A mock response — replace with real logic later
    return [
        {"item_id": "m1", "title": "Mock Movie", "domain": "movie", "score": 0.92,
         "explanation": "Mock: You liked sci-fi thrillers."}
    ]
