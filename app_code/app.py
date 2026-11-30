import os
from fastapi import FastAPI, HTTPException

app = FastAPI()

APP_VERSION = os.getenv("APP_VERSION", "1.0.0")
# Configuration defect trigger for v2.0.0: expects a specific DB config format
DB_CONFIG = os.getenv("DB_CONFIG_URI", "")


@app.get("/")
def read_root():
    return {
        "service": "order-status-api",
        "version": APP_VERSION,
        "status": "Order #1024 is Shipped",
    }


@app.get("/health")
def health_check():
    # Simulate a config defect introduced in v2.0.0:
    # v2 requires 'postgres://' prefix, whereas the existing K8s ConfigMap provides 'mysql://'
    if APP_VERSION.startswith("2.") and not DB_CONFIG.startswith("postgres://"):
        raise HTTPException(
            status_code=503,
            detail=f"Configuration Error in v{APP_VERSION}: Invalid DB_CONFIG_URI scheme",
        )

    return {"status": "healthy", "version": APP_VERSION}