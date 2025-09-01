# tiny Celery task file
import os
from celery import Celery
import time

REDIS_URL = os.getenv("REDIS_URL", "redis://redis:6379/0")

celery = Celery("tasks", broker=REDIS_URL, backend=REDIS_URL)

@celery.task
def ping_task(msg="pong"):
    time.sleep(1)
    return f"ok:{msg}"

