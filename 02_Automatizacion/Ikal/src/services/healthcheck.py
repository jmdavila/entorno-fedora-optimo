from src.core.config import APP_NAME, APP_VERSION, APP_ENV

def get_health_status() -> dict:
    return {
        "app_name": APP_NAME,
        "version": APP_VERSION,
        "environment": APP_ENV,
        "status": "ok"
    }
