from src.core.config import APP_NAME, APP_VERSION, APP_ENV, LLM_MODE
from src.core.logger import get_logger
from src.services.healthcheck import get_health_status
from src.services.llm_service import get_llm_response
from src.utils.helpers import print_banner

logger = get_logger(__name__)


def main() -> None:
    """
    Punto de entrada principal de la aplicación Ikal.
    """

    print_banner(f"{APP_NAME} v{APP_VERSION}")

    logger.info("Iniciando aplicación...")
    logger.info(f"Entorno de ejecución: {APP_ENV}")
    logger.info(f"Modo LLM: {LLM_MODE}")

    try:
        health = get_health_status()
        logger.info(f"Estado general del sistema: {health}")

        prompt = "Explícame qué es una órbita elíptica en física."
        logger.info(f"Consulta de prueba: {prompt}")

        response = get_llm_response(prompt)

        print("\nConsulta:")
        print(prompt)

        print("\nRespuesta:")
        print(response)

        print("\nAplicación inicializada correctamente.")

    except Exception as e:
        logger.error(f"Error durante la inicialización: {e}", exc_info=True)
        print("Error al iniciar la aplicación.")


if __name__ == "__main__":
    main()
