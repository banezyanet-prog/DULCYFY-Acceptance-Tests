@acceptance @EP03 @US28
Feature: US28 - Insignia de negocio confiable
  Como vendedor de postres, deseo mostrar una insignia de Taller Seguro para generar confianza.

  Business rule:
    El sistema muestra la insignia a los negocios que cumplen los requisitos establecidos.

  @AT-US28-01 @happy_path
  Scenario: Mostrar la insignia a un negocio aprobado
    Given que el vendedor V003 cumple todos los requisitos de "Taller Seguro"
    And que la verificación fue aprobada
    When un cliente abre el perfil del vendedor V003
    Then el sistema debe mostrar la insignia "Taller Seguro"
    And debe permitir consultar la fecha de verificación

  @AT-US28-02 @revocation
  Scenario: Ocultar la insignia cuando la aprobación caduca
    Given que la certificación del vendedor V003 está vencida
    When un cliente abre su perfil
    Then el sistema no debe mostrar la insignia como vigente
    And debe mostrar el estado "Verificación vencida"
