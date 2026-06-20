@acceptance @EP02 @US19
Feature: US19 - Verificación de insumos utilizados
  Como usuario con restricciones alimentarias, deseo ver fotos e información de los insumos utilizados para verificar su calidad.

  Business rule:
    El sistema permite visualizar imágenes e información de los insumos registrados por el vendedor.

  @AT-US19-01 @happy_path
  Scenario: Visualizar evidencia de los insumos
    Given que el vendedor V006 registró la marca, descripción e imagen del insumo I001
    When el usuario abre la sección "Insumos utilizados" del producto P060
    Then el sistema debe mostrar la marca del insumo I001
    And debe mostrar su descripción
    And debe mostrar la imagen registrada

  @AT-US19-02 @missing_information
  Scenario: Informar que no existe evidencia registrada
    Given que el vendedor V006 no registró imágenes para el insumo I002
    When el usuario consulta el insumo I002
    Then el sistema debe mostrar "Imagen no proporcionada por el vendedor"
    And no debe mostrar una imagen genérica como evidencia real
