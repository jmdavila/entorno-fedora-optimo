from src.core.config import LLM_MODE


def generate_mock_response(prompt: str) -> str:
    """
    Genera una respuesta simulada en función del contenido del prompt.
    """

    normalized_prompt = prompt.strip().lower()

    if not normalized_prompt:
        return "[RESPUESTA SIMULADA] No se recibió ninguna consulta."

    if "hola" in normalized_prompt:
        return (
            "[RESPUESTA SIMULADA] Hola. Soy Ikal, tu asistente en fase de desarrollo. "
            "Actualmente opero en modo de simulación sin conexión a API."
        )

    if "física" in normalized_prompt or "fisica" in normalized_prompt:
        return (
            "[RESPUESTA SIMULADA] La física estudia las leyes fundamentales de la naturaleza, "
            "incluyendo materia, energía, espacio, tiempo e interacciones."
        )

    if "órbita" in normalized_prompt or "orbita" in normalized_prompt:
        return (
            "[RESPUESTA SIMULADA] Una órbita elíptica es una trayectoria cerrada descrita "
            "por un cuerpo alrededor de otro bajo la acción de una interacción central, "
            "como la gravedad en el problema kepleriano."
        )

    if "apiario" in normalized_prompt or "abejas" in normalized_prompt:
        return (
            "[RESPUESTA SIMULADA] Un apiario bien diseñado requiere ubicación adecuada, "
            "fuente de agua, sanidad, flora escalonada y manejo técnico de colmenas."
        )

    if "telegram" in normalized_prompt:
        return (
            "[RESPUESTA SIMULADA] Telegram puede funcionar como interfaz práctica para un asistente, "
            "permitiendo interacción por mensajes y automatización."
        )

    return (
        "[RESPUESTA SIMULADA] Ikal recibió tu consulta correctamente. "
        f'Texto recibido: "{prompt}"'
    )


def get_llm_response(prompt: str) -> str:
    """
    Devuelve una respuesta según el modo configurado del sistema.
    """

    if LLM_MODE == "mock":
        return generate_mock_response(prompt)

    return (
        "[RESPUESTA SIMULADA] El modo configurado no está implementado todavía. "
        "Usa LLM_MODE=mock para las pruebas actuales."
    )
