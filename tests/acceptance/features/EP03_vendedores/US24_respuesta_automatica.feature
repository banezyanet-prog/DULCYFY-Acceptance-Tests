@acceptance @EP03 @US24
Feature: US24 - Respuesta automática a consultas
  Como vendedor de postres, deseo que el asistente responda dudas frecuentes para reducir mi carga operativa.

  Business rule:
    El asistente responde automáticamente preguntas comunes sobre ingredientes, precios y disponibilidad.

  @AT-US24-01 @happy_path
  Scenario: Responder una pregunta frecuente
    Given que la pregunta "¿Este producto contiene lactosa?" está registrada en la base de preguntas frecuentes
    When un cliente envía esa pregunta sobre el producto P103
    Then el asistente debe responder usando la información registrada del producto
    And la respuesta debe indicar si contiene lactosa

  @AT-US24-02 @fallback
  Scenario: Derivar una consulta no reconocida al vendedor
    Given que una consulta no coincide con ninguna pregunta frecuente
    When el cliente envía la consulta
    Then el asistente debe informar que la consulta será derivada
    And el sistema debe crear un mensaje pendiente para el vendedor
