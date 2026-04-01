from src.core.config import APP_NAME, APP_VERSION, APP_ENV, LLM_MODE
from src.core.logger import get_logger
from src.services.healthcheck import get_health_status
from src.services.llm_service import get_llm_response
from src.utils.helpers import print_banner

logger = get_logger(__name__)


def main() -> None:
    """
    Punto de entrada principal de la aplicación Ikal.
    Inicia una sesión interactiva por consola.
    """

    print_banner(f"{APP_NAME} v{APP_VERSION}")

    logger.info("Iniciando aplicación...")
    logger.info(f"Entorno de ejecución: {APP_ENV}")
    logger.info(f"Modo LLM: {LLM_MODE}")

    try:
        health = get_health_status()
        logger.info(f"Estado general del sistema: {health}")

        print("Ikal está listo para interactuar contigo.")
        print("Escribe tu consulta y presiona Enter.")
        print("Para salir, escribe: salir\n")

        while True:
            prompt = input("Tú > ").strip()

            if not prompt:
                print("Ikal > No se recibió ninguna consulta.")
                continue

            if prompt.lower() in {"salir", "exit", "quit"}:
                print("Ikal > Cerrando sesión. Hasta pronto.")
                logger.info("Sesión finalizada por el usuario.")
                break

            logger.info(f"Consulta recibida: {prompt}")

            response = get_llm_response(prompt)

            print(f"Ikal > {response}\n")

    except KeyboardInterrupt:
        print("\nIkal > Sesión interrumpida manualmente.")
        logger.info("Sesión interrumpida por teclado.")

    except Exception as e:
        logger.error(f"Error durante la ejecución: {e}", exc_info=True)
        print("Ikal > Ocurrió un error durante la ejecución.")


if __name__ == "__main__":
    main()
