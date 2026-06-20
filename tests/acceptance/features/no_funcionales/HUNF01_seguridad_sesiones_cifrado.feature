@acceptance @Transversal_EP02_EP03 @HUNF01
Feature: HUNF01 - Seguridad de sesiones y datos sensibles
  Como usuario de DULCYFY, quiero que mis datos sensibles estén protegidos durante su transmisión y almacenamiento para evitar accesos o filtraciones.

  Business rule:
    Las comunicaciones usan HTTPS, los datos sensibles no se exponen en respuestas ni registros y las sesiones inactivas expiran.

  @AT-HUNF01-01 @security
  Scenario: Proteger la transmisión de datos sensibles
    Given que el usuario envía restricciones alimentarias al sistema
    When la solicitud es transmitida al servidor
    Then la conexión debe utilizar HTTPS
    And la respuesta no debe incluir contraseñas, tokens completos ni datos sensibles innecesarios
    And los registros de aplicación no deben almacenar la información sensible en texto plano

  @AT-HUNF01-02 @session
  Scenario: Cerrar una sesión inactiva
    Given que el usuario inició sesión
    And que han transcurrido 15 minutos sin actividad
    When intenta acceder a una función protegida
    Then el sistema debe invalidar la sesión
    And debe solicitar una nueva autenticación
