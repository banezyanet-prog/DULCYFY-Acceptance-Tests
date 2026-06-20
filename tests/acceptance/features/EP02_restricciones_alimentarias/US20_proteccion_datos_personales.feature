@acceptance @EP02 @US20
Feature: US20 - Protección de datos personales
  Como usuario con restricciones alimentarias, deseo que mi información médica esté protegida para asegurar mi privacidad.

  Business rule:
    La información sensible solo puede ser consultada y modificada por usuarios autorizados.

  @AT-US20-01 @authorization
  Scenario: Permitir acceso al propietario de los datos
    Given que el usuario U001 está autenticado
    And que el perfil médico pertenece al usuario U001
    When el usuario solicita ver sus restricciones alimentarias
    Then el sistema debe mostrar únicamente los datos del usuario U001
    And debe permitir modificar sus propias restricciones

  @AT-US20-02 @security
  Scenario: Denegar acceso a datos de otro usuario
    Given que el usuario U002 está autenticado
    And que el perfil médico solicitado pertenece al usuario U001
    When el usuario U002 intenta acceder al perfil de U001
    Then el sistema debe denegar el acceso
    And debe responder con el estado "403 Forbidden"
    And debe registrar el intento de acceso no autorizado
