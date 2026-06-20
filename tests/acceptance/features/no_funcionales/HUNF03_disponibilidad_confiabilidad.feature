@acceptance @Transversal_EP02_EP03 @HUNF03
Feature: HUNF03 - Disponibilidad y recuperación
  Como usuario de DULCYFY, quiero que las funciones esenciales estén disponibles y se recuperen de fallos temporales sin perder ni duplicar información.

  Business rule:
    El servicio mantiene al menos 99 por ciento de respuestas exitosas en la prueba de disponibilidad y evita duplicados al reintentar una operación.

  @AT-HUNF03-01 @availability
  Scenario: Cumplir la disponibilidad mínima del servicio
    Given que se ejecutan 100 solicitudes consecutivas al servicio de salud de la aplicación
    When finaliza la prueba de disponibilidad
    Then al menos 99 solicitudes deben responder correctamente
    And las respuestas fallidas deben quedar registradas para diagnóstico

  @AT-HUNF03-02 @recovery
  Scenario: Reintentar una compra sin duplicarla
    Given que un cliente confirma una compra con el identificador único "TX-001"
    And que la conexión se interrumpe antes de recibir la confirmación
    When la aplicación reintenta la operación con el mismo identificador
    Then el sistema debe registrar una sola compra
    And debe devolver el resultado de la operación original
