@acceptance @Transversal_EP02_EP03 @HUNF02
Feature: HUNF02 - Rendimiento de operaciones críticas
  Como usuario de DULCYFY, quiero recibir respuestas rápidas para completar mis tareas sin demoras.

  Business rule:
    Al menos el 95 por ciento de las operaciones críticas responde dentro del tiempo máximo definido bajo una carga de 100 solicitudes.

  @AT-HUNF02-01 @performance
  Scenario: Cumplir el tiempo de respuesta de operaciones críticas
    Given que el entorno de prueba dispone de 100 solicitudes por operación
    When se ejecutan las operaciones de consulta de ingrediente, filtrado de catálogo y lectura de un QR válido
    Then al menos 95 solicitudes de cada operación deben responder en 3000 milisegundos o menos
    And ninguna solicitud debe superar 5000 milisegundos

  @AT-HUNF02-02 @performance
  Scenario: Mantener el tiempo de carga del panel de ventas
    Given que el vendedor tiene 1000 registros de ventas
    When abre el panel de analíticas
    Then el panel debe mostrar los indicadores principales en 4000 milisegundos o menos
