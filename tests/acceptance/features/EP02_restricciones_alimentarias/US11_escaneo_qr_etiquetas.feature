@acceptance @EP02 @US11
Feature: US11 - Escaneo QR de etiquetas
  Como usuario con restricciones alimentarias, deseo escanear ingredientes con la cámara para recibir un análisis rápido de seguridad.

  Business rule:
    El sistema escanea la etiqueta e identifica ingredientes de riesgo según las restricciones registradas.

  @AT-US11-01 @happy_path
  Scenario: Detectar un ingrediente de riesgo al escanear una etiqueta
    Given que el usuario U001 inició sesión
    And que tiene registrada la restricción "Intolerancia a la lactosa"
    And que el código QR "QR-001" corresponde a un producto que contiene leche
    When el usuario escanea el código QR "QR-001"
    Then el sistema debe identificar el producto
    And debe mostrar "Leche" como ingrediente de riesgo
    And debe mostrar una alerta de incompatibilidad

  @AT-US11-02 @negative
  Scenario: Informar que una etiqueta no puede ser reconocida
    Given que el usuario U001 inició sesión
    And que el código QR "QR-INVALIDO" no corresponde a un producto registrado
    When el usuario intenta escanear el código QR
    Then el sistema no debe emitir un resultado de compatibilidad
    And debe mostrar el mensaje "No se pudo reconocer la etiqueta"
    And debe permitir volver a intentar el escaneo
