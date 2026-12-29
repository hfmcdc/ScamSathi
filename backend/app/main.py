from fastapi import FastAPI
from pydantic import BaseModel, Field

from app.services.rules import check_message

app = FastAPI(title="ScamSathi API")


class MessageRequest(BaseModel):
    text: str = Field(min_length=1, max_length=5000)


@app.get("/health")
def health():
    return {"status": "ok"}


@app.post("/analyse/message")
def analyse_message(request: MessageRequest):
    # The message is deliberately never logged or stored.
    return check_message(request.text)
