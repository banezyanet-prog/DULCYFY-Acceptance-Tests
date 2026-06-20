# Acceptance Tests - DULCYFY

## 1. Objetivo

Esta sección presenta la aproximación al conjunto de Acceptance Tests de DULCYFY. Los casos fueron redactados en Gherkin mediante la estructura Given-When-Then y contienen datos concretos, resultados observables y escenarios alternativos o negativos.

## 2. Alcance seleccionado

Se seleccionaron dos Epics de core business:

- **EP02 - Experiencia para personas con restricciones alimentarias:** US11 a US20.
- **EP03 - Experiencia para vendedores y emprendimientos de postres:** US21 a US30.

También se definieron cuatro historias de usuario no funcionales obligatorias:

- **HUNF01:** Seguridad de sesiones y datos sensibles.
- **HUNF02:** Rendimiento de operaciones críticas.
- **HUNF03:** Disponibilidad y recuperación.
- **HUNF04:** Accesibilidad y compatibilidad de interfaz.

En total se incluyen **24 archivos `.feature`** y **48 escenarios de aceptación**.

## 3. Convención de identificación

- `AT-USxx-01`: caso principal de una historia funcional.
- `AT-USxx-02`: caso alternativo, negativo o de regla de negocio.
- `AT-HUNFxx-01/02`: prueba asociada con una historia no funcional.

## 4. Relación entre tests diseñados y archivos `.feature`

| Epic/Alcance | User Story | Tipo | Archivo .feature | Acceptance Tests |
|---|---|---|---|---|
| EP02 | US11 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US11_escaneo_qr_etiquetas.feature` | AT-US11-01, AT-US11-02 |
| EP02 | US12 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US12_configuracion_restricciones.feature` | AT-US12-01, AT-US12-02 |
| EP02 | US13 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US13_bloqueo_ingredientes.feature` | AT-US13-01, AT-US13-02 |
| EP02 | US14 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US14_consulta_inteligente_ingredientes.feature` | AT-US14-01, AT-US14-02 |
| EP02 | US15 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US15_contaminacion_cruzada.feature` | AT-US15-01, AT-US15-02 |
| EP02 | US16 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US16_alertas_cambios_receta.feature` | AT-US16-01, AT-US16-02 |
| EP02 | US17 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US17_reporte_reacciones.feature` | AT-US17-01, AT-US17-02 |
| EP02 | US18 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US18_contacto_vendedor.feature` | AT-US18-01, AT-US18-02 |
| EP02 | US19 | Funcional | `tests/acceptance/features/EP02_restricciones_alimentarias/US19_verificacion_insumos.feature` | AT-US19-01, AT-US19-02 |
| EP02 | US20 | Funcional / privacidad | `tests/acceptance/features/EP02_restricciones_alimentarias/US20_proteccion_datos_personales.feature` | AT-US20-01, AT-US20-02 |
| EP03 | US21 | Funcional | `tests/acceptance/features/EP03_vendedores/US21_registro_alergenos.feature` | AT-US21-01, AT-US21-02 |
| EP03 | US22 | Funcional | `tests/acceptance/features/EP03_vendedores/US22_gestion_stock.feature` | AT-US22-01, AT-US22-02 |
| EP03 | US23 | Funcional | `tests/acceptance/features/EP03_vendedores/US23_estado_pedidos.feature` | AT-US23-01, AT-US23-02 |
| EP03 | US24 | Funcional | `tests/acceptance/features/EP03_vendedores/US24_respuesta_automatica.feature` | AT-US24-01, AT-US24-02 |
| EP03 | US25 | Funcional | `tests/acceptance/features/EP03_vendedores/US25_analisis_ventas.feature` | AT-US25-01, AT-US25-02 |
| EP03 | US26 | Funcional | `tests/acceptance/features/EP03_vendedores/US26_datos_entrega.feature` | AT-US26-01, AT-US26-02 |
| EP03 | US27 | Funcional | `tests/acceptance/features/EP03_vendedores/US27_horario_atencion.feature` | AT-US27-01, AT-US27-02 |
| EP03 | US28 | Funcional | `tests/acceptance/features/EP03_vendedores/US28_insignia_negocio_confiable.feature` | AT-US28-01, AT-US28-02 |
| EP03 | US29 | Funcional | `tests/acceptance/features/EP03_vendedores/US29_actualizacion_masiva_precios.feature` | AT-US29-01, AT-US29-02 |
| EP03 | US30 | Funcional | `tests/acceptance/features/EP03_vendedores/US30_gestion_resenas.feature` | AT-US30-01, AT-US30-02 |
| Transversal EP02-EP03 | HUNF01 | No funcional - Seguridad | `tests/acceptance/features/no_funcionales/HUNF01_seguridad_sesiones_cifrado.feature` | AT-HUNF01-01, AT-HUNF01-02 |
| Transversal EP02-EP03 | HUNF02 | No funcional - Rendimiento | `tests/acceptance/features/no_funcionales/HUNF02_rendimiento_tiempo_respuesta.feature` | AT-HUNF02-01, AT-HUNF02-02 |
| Transversal EP02-EP03 | HUNF03 | No funcional - Disponibilidad y confiabilidad | `tests/acceptance/features/no_funcionales/HUNF03_disponibilidad_confiabilidad.feature` | AT-HUNF03-01, AT-HUNF03-02 |
| Transversal EP02-EP03 | HUNF04 | No funcional - Usabilidad, accesibilidad y compatibilidad | `tests/acceptance/features/no_funcionales/HUNF04_accesibilidad_compatibilidad.feature` | AT-HUNF04-01, AT-HUNF04-02 |

## 5. Estructura del repositorio

```text
DULCYFY/
├── tests/
│   └── acceptance/
│       └── features/
│           ├── EP02_restricciones_alimentarias/
│           ├── EP03_vendedores/
│           └── no_funcionales/
├── docs/
│   └── acceptance-tests/
│       ├── SECCION_ACCEPTANCE_TESTS_COMPLETA.md
│       ├── matriz_trazabilidad_acceptance_tests.csv
│       └── evidencias/
│           └── analytics-colaboracion/
└── reports/
    └── cucumber/
```

## 6. Ruta del repositorio

**URL del repositorio:** `[PEGAR AQUÍ LA URL REAL DEL REPOSITORIO]`

**Ruta de los archivos Gherkin:** `tests/acceptance/features/`

**Ruta de las evidencias:** `docs/acceptance-tests/evidencias/analytics-colaboracion/`

**Ruta sugerida para reportes de ejecución:** `reports/cucumber/`

> La URL debe reemplazarse por la dirección real del repositorio del equipo. No debe presentarse una URL inventada.

## 7. Evidencias de colaboración

Se deben insertar capturas legibles de las vistas de analíticos del repositorio. Como mínimo:

1. Vista **Insights > Contributors**, donde aparezcan los participantes y sus contribuciones.
2. Vista **Insights > Network** o historial de commits/branches, donde se evidencie la colaboración.
3. Captura adicional del historial de commits filtrado por integrantes si la vista de Contributors no muestra a todos.

Cada imagen debe incluir un pie de figura con la fecha de consulta, el nombre de la vista y una explicación breve de lo que evidencia.

## 8. Código de los archivos `.feature`

Los códigos completos se presentan a continuación.

## US11 - `US11_escaneo_qr_etiquetas.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US11_escaneo_qr_etiquetas.feature`

```gherkin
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
```
## US12 - `US12_configuracion_restricciones.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US12_configuracion_restricciones.feature`

```gherkin
@acceptance @EP02 @US12
Feature: US12 - Configuración de restricciones alimentarias
  Como usuario con restricciones alimentarias, deseo configurar mi condición para que la aplicación bloquee opciones peligrosas.

  Business rule:
    El usuario puede registrar sus restricciones y el sistema oculta automáticamente los productos incompatibles.

  @AT-US12-01 @happy_path
  Scenario: Guardar una restricción y ocultar productos incompatibles
    Given que el usuario U001 inició sesión
    And que no tiene restricciones registradas
    And que el producto P001 contiene lactosa
    And que el producto P002 está registrado como libre de lactosa
    When el usuario selecciona "Intolerancia a la lactosa"
    And guarda su perfil alimentario
    Then el sistema debe registrar la restricción
    And debe ocultar el producto P001 de las opciones compatibles
    And debe mantener visible el producto P002

  @AT-US12-02 @persistence
  Scenario: Conservar las restricciones después de una nueva sesión
    Given que el usuario U001 tiene registrada la restricción "Intolerancia a la lactosa"
    When el usuario cierra sesión
    And vuelve a iniciar sesión
    Then el sistema debe recuperar la restricción registrada
    And debe continuar excluyendo los productos incompatibles
```
## US13 - `US13_bloqueo_ingredientes.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US13_bloqueo_ingredientes.feature`

```gherkin
@acceptance @EP02 @US13
Feature: US13 - Bloqueo de ingredientes
  Como usuario con restricciones alimentarias, deseo marcar ingredientes específicos para recibir alertas críticas.

  Business rule:
    El sistema permite seleccionar ingredientes restringidos y excluye los productos que los incluyan.

  @AT-US13-01 @happy_path
  Scenario: Bloquear un ingrediente específico
    Given que el usuario U002 inició sesión
    And que el producto P010 contiene "Maní"
    When el usuario agrega "Maní" a su lista de ingredientes bloqueados
    Then el sistema debe guardar el ingrediente bloqueado
    And debe excluir el producto P010 de los resultados compatibles
    And debe mostrar una alerta cuando el usuario abra el detalle del producto P010

  @AT-US13-02 @update
  Scenario: Quitar un ingrediente de la lista de bloqueo
    Given que el usuario U002 tiene bloqueado el ingrediente "Maní"
    When el usuario elimina "Maní" de su lista de ingredientes bloqueados
    Then el sistema debe actualizar el perfil
    And los productos con maní deben volver a evaluarse con las demás restricciones del usuario
```
## US14 - `US14_consulta_inteligente_ingredientes.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US14_consulta_inteligente_ingredientes.feature`

```gherkin
@acceptance @EP02 @US14
Feature: US14 - Consulta inteligente de ingredientes
  Como usuario con restricciones alimentarias, deseo consultar al asistente sobre un ingrediente para ganar confianza antes de ordenar.

  Business rule:
    El asistente responde si el ingrediente es compatible con las restricciones registradas por el usuario.

  @AT-US14-01 @happy_path
  Scenario: Consultar un ingrediente incompatible
    Given que el usuario U001 tiene registrada la restricción "Intolerancia a la lactosa"
    And que la base de conocimiento clasifica la leche en polvo como ingrediente con lactosa
    When el usuario consulta "Leche en polvo" al asistente
    Then el asistente debe indicar que el ingrediente no es compatible
    And debe explicar que la incompatibilidad se debe a la presencia de lactosa

  @AT-US14-02 @unknown_data
  Scenario: No declarar seguro un ingrediente desconocido
    Given que el ingrediente "Mezcla artesanal Z" no existe en la base de conocimiento
    When el usuario consulta "Mezcla artesanal Z"
    Then el asistente debe informar que no dispone de información suficiente
    And no debe clasificar el ingrediente como seguro
    And debe recomendar revisar la composición o consultar al vendedor
```
## US15 - `US15_contaminacion_cruzada.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US15_contaminacion_cruzada.feature`

```gherkin
@acceptance @EP02 @US15
Feature: US15 - Información sobre contaminación cruzada
  Como usuario con restricciones alimentarias, deseo saber si el taller maneja harinas para evitar riesgos de contaminación cruzada.

  Business rule:
    El sistema muestra la información de riesgo de contaminación cruzada proporcionada por el vendedor.

  @AT-US15-01 @happy_path
  Scenario: Mostrar riesgo de contaminación cruzada informado por el vendedor
    Given que el vendedor V001 declaró que su taller manipula harina de trigo
    And que el usuario U003 tiene registrada la condición "Celiaquía"
    When el usuario abre el producto P020 del vendedor V001
    Then el sistema debe mostrar una advertencia de posible contaminación cruzada
    And debe indicar que el taller manipula harina de trigo

  @AT-US15-02 @missing_information
  Scenario: Advertir cuando el vendedor no proporcionó información
    Given que el vendedor V002 no registró información sobre contaminación cruzada
    When el usuario abre un producto del vendedor V002
    Then el sistema debe mostrar "Información de contaminación cruzada no proporcionada"
    And no debe presentar el producto como libre de riesgo
```
## US16 - `US16_alertas_cambios_receta.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US16_alertas_cambios_receta.feature`

```gherkin
@acceptance @EP02 @US16
Feature: US16 - Alertas por cambios de receta
  Como usuario con restricciones alimentarias, deseo recibir una alerta si un postre seguro cambia su receta.

  Business rule:
    El sistema notifica al usuario cuando se modifican ingredientes de un producto guardado o recomendado.

  @AT-US16-01 @happy_path
  Scenario: Notificar un cambio de receta relevante
    Given que el usuario U001 guardó el producto P030 como favorito
    And que la receta original de P030 no contenía leche
    When el vendedor agrega leche a la receta de P030
    Then el sistema debe registrar el cambio de ingredientes
    And debe notificar al usuario U001
    And la notificación debe indicar que el producto puede dejar de ser compatible

  @AT-US16-02 @no_change
  Scenario: No duplicar alertas cuando la receta no cambió
    Given que el producto P030 no presenta cambios desde la última revisión
    When el sistema ejecuta la verificación de recetas
    Then no debe generar una nueva alerta para el usuario
```
## US17 - `US17_reporte_reacciones.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US17_reporte_reacciones.feature`

```gherkin
@acceptance @EP02 @US17
Feature: US17 - Reporte de reacciones o malestares
  Como usuario con restricciones alimentarias, deseo reportar malestares para evitar futuras recomendaciones similares.

  Business rule:
    El usuario puede registrar incidentes y el sistema ajusta futuras recomendaciones.

  @AT-US17-01 @happy_path
  Scenario: Registrar un malestar y ajustar recomendaciones
    Given que el usuario U004 consumió el producto P040
    When registra un malestar asociado al ingrediente "Sorbitol"
    And envía el reporte
    Then el sistema debe guardar el incidente
    And debe excluir o advertir productos con sorbitol en futuras recomendaciones
    And debe mostrar una confirmación del registro

  @AT-US17-02 @validation
  Scenario: Rechazar un reporte sin datos mínimos
    Given que el usuario U004 abrió el formulario de reporte
    When intenta enviarlo sin seleccionar producto ni describir el malestar
    Then el sistema no debe guardar el reporte
    And debe indicar los campos obligatorios
```
## US18 - `US18_contacto_vendedor.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US18_contacto_vendedor.feature`

```gherkin
@acceptance @EP02 @US18
Feature: US18 - Contacto directo con el vendedor
  Como usuario con restricciones alimentarias, deseo contactar al vendedor para resolver dudas sobre la manipulación del producto.

  Business rule:
    El sistema permite enviar consultas directas al vendedor desde la plataforma.

  @AT-US18-01 @happy_path
  Scenario: Enviar una consulta al vendedor
    Given que el usuario U005 inició sesión
    And que el producto P050 pertenece al vendedor V005
    When el usuario escribe "¿Utiliza utensilios separados para productos sin gluten?"
    And envía la consulta
    Then el sistema debe registrar el mensaje
    And debe asociarlo al usuario U005, al vendedor V005 y al producto P050
    And debe mostrar el estado "Enviado"

  @AT-US18-02 @validation
  Scenario: Impedir el envío de una consulta vacía
    Given que el usuario U005 abrió el formulario de contacto
    When intenta enviar el mensaje sin contenido
    Then el sistema no debe crear la consulta
    And debe mostrar "Escribe una consulta antes de enviar"
```
## US19 - `US19_verificacion_insumos.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US19_verificacion_insumos.feature`

```gherkin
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
```
## US20 - `US20_proteccion_datos_personales.feature`

**Ruta:** `tests/acceptance/features/EP02_restricciones_alimentarias/US20_proteccion_datos_personales.feature`

```gherkin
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
```
## US21 - `US21_registro_alergenos.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US21_registro_alergenos.feature`

```gherkin
@acceptance @EP03 @US21
Feature: US21 - Registro de alérgenos en productos
  Como vendedor de postres, deseo registrar alérgenos en mis productos para informar automáticamente al cliente.

  Business rule:
    El sistema permite agregar y visualizar alérgenos asociados a cada producto.

  @AT-US21-01 @happy_path
  Scenario: Registrar alérgenos en un producto
    Given que el vendedor V001 inició sesión
    And que está editando el producto P101
    When selecciona los alérgenos "Leche" y "Huevo"
    And guarda el producto
    Then el sistema debe asociar ambos alérgenos al producto P101
    And los clientes deben visualizarlos en el detalle del producto

  @AT-US21-02 @validation
  Scenario: Evitar alérgenos duplicados
    Given que el producto P101 ya tiene registrado el alérgeno "Leche"
    When el vendedor intenta agregar nuevamente "Leche"
    Then el sistema debe conservar un solo registro del alérgeno
    And debe informar que el alérgeno ya estaba asociado
```
## US22 - `US22_gestion_stock.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US22_gestion_stock.feature`

```gherkin
@acceptance @EP03 @US22
Feature: US22 - Gestión de stock
  Como vendedor de postres, deseo limitar el stock disponible para evitar vender productos agotados.

  Business rule:
    El sistema actualiza automáticamente la disponibilidad según el stock registrado.

  @AT-US22-01 @happy_path
  Scenario: Descontar stock después de una compra confirmada
    Given que el producto P102 tiene un stock de 2 unidades
    When un cliente confirma la compra de 2 unidades
    Then el stock del producto P102 debe quedar en 0
    And el producto debe mostrarse como "Agotado"
    And no debe aceptar nuevas compras

  @AT-US22-02 @validation
  Scenario: Rechazar una cantidad mayor al stock disponible
    Given que el producto P102 tiene un stock de 1 unidad
    When un cliente intenta comprar 2 unidades
    Then el sistema no debe confirmar la compra
    And debe mostrar "Stock insuficiente"
    And el stock debe mantenerse en 1
```
## US23 - `US23_estado_pedidos.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US23_estado_pedidos.feature`

```gherkin
@acceptance @EP03 @US23
Feature: US23 - Actualización del estado de pedidos
  Como vendedor de postres, deseo marcar órdenes como En preparación o Listo para informar al cliente.

  Business rule:
    El cliente recibe una notificación cuando cambia el estado de su pedido.

  @AT-US23-01 @happy_path
  Scenario: Actualizar el pedido a Listo
    Given que el pedido O001 está en estado "En preparación"
    When el vendedor cambia el estado a "Listo"
    Then el sistema debe guardar el nuevo estado
    And debe notificar al cliente del pedido O001
    And la notificación debe indicar "Tu pedido está listo"

  @AT-US23-02 @business_rule
  Scenario: Impedir una transición de estado inválida
    Given que el pedido O001 está en estado "Entregado"
    When el vendedor intenta cambiarlo a "En preparación"
    Then el sistema debe rechazar la transición
    And debe mantener el estado "Entregado"
```
## US24 - `US24_respuesta_automatica.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US24_respuesta_automatica.feature`

```gherkin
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
```
## US25 - `US25_analisis_ventas.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US25_analisis_ventas.feature`

```gherkin
@acceptance @EP03 @US25
Feature: US25 - Análisis de ventas
  Como vendedor de postres, deseo ver analíticas de mis postres más vendidos para ajustar mi producción.

  Business rule:
    El sistema muestra reportes de ventas y productos con mayor demanda.

  @AT-US25-01 @happy_path
  Scenario: Mostrar productos más vendidos en un periodo
    Given que el vendedor V001 tiene ventas registradas en junio de 2026
    When selecciona el periodo del 1 al 30 de junio de 2026
    Then el sistema debe mostrar la cantidad vendida y el ingreso por producto
    And debe ordenar los productos de mayor a menor cantidad vendida
    And debe identificar el producto con mayor demanda

  @AT-US25-02 @empty_state
  Scenario: Mostrar estado vacío cuando no existen ventas
    Given que el vendedor V001 no tiene ventas en mayo de 2026
    When consulta ese periodo
    Then el sistema debe mostrar "No hay ventas registradas para el periodo seleccionado"
    And no debe mostrar valores inventados
```
## US26 - `US26_datos_entrega.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US26_datos_entrega.feature`

```gherkin
@acceptance @EP03 @US26
Feature: US26 - Gestión de datos de entrega
  Como vendedor de postres, deseo acceder a la dirección y contacto del cliente para coordinar la entrega.

  Business rule:
    El sistema muestra la información de entrega asociada a cada pedido únicamente al vendedor correspondiente.

  @AT-US26-01 @happy_path
  Scenario: Visualizar los datos de entrega de un pedido propio
    Given que el pedido O010 pertenece al vendedor V001
    And que el vendedor V001 inició sesión
    When abre el detalle del pedido O010
    Then el sistema debe mostrar la dirección y el teléfono asociados al pedido
    And no debe mostrar datos médicos del cliente

  @AT-US26-02 @authorization
  Scenario: Impedir acceso a pedidos de otro vendedor
    Given que el pedido O010 pertenece al vendedor V001
    And que el vendedor V002 inició sesión
    When el vendedor V002 intenta abrir el pedido O010
    Then el sistema debe denegar el acceso
    And no debe revelar la dirección ni el teléfono del cliente
```
## US27 - `US27_horario_atencion.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US27_horario_atencion.feature`

```gherkin
@acceptance @EP03 @US27
Feature: US27 - Configuración de horario de atención
  Como vendedor de postres, deseo definir mis horas de atención para evitar pedidos fuera de tiempo.

  Business rule:
    El sistema restringe pedidos fuera del horario configurado.

  @AT-US27-01 @happy_path
  Scenario: Aceptar un pedido dentro del horario
    Given que el vendedor V001 atiende de 09:00 a 18:00
    And que la hora actual es 15:00
    When un cliente intenta confirmar un pedido
    Then el sistema debe permitir continuar con la compra

  @AT-US27-02 @business_rule
  Scenario: Bloquear un pedido fuera del horario
    Given que el vendedor V001 atiende de 09:00 a 18:00
    And que la hora actual es 20:00
    When un cliente intenta confirmar un pedido
    Then el sistema debe bloquear la confirmación
    And debe mostrar el horario de atención del vendedor
```
## US28 - `US28_insignia_negocio_confiable.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US28_insignia_negocio_confiable.feature`

```gherkin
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
```
## US29 - `US29_actualizacion_masiva_precios.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US29_actualizacion_masiva_precios.feature`

```gherkin
@acceptance @EP03 @US29
Feature: US29 - Actualización masiva de precios
  Como vendedor de postres, deseo actualizar precios u ofertas de varios productos a la vez para ahorrar tiempo.

  Business rule:
    El sistema permite seleccionar múltiples productos y aplicar cambios simultáneamente.

  @AT-US29-01 @happy_path
  Scenario: Actualizar el precio de varios productos
    Given que el vendedor V001 seleccionó los productos P201, P202 y P203
    When aplica un incremento de 10 por ciento
    And confirma la operación
    Then el sistema debe actualizar los tres precios
    And debe mostrar un resumen de productos modificados

  @AT-US29-02 @atomicity
  Scenario: No aplicar una actualización con un precio inválido
    Given que el vendedor seleccionó tres productos
    When intenta establecer el precio en -5 soles
    Then el sistema debe rechazar la operación completa
    And ningún precio debe modificarse
    And debe mostrar "El precio debe ser mayor que cero"
```
## US30 - `US30_gestion_resenas.feature`

**Ruta:** `tests/acceptance/features/EP03_vendedores/US30_gestion_resenas.feature`

```gherkin
@acceptance @EP03 @US30
Feature: US30 - Gestión de reseñas
  Como vendedor de postres, deseo gestionar las reseñas de mis clientes para mejorar mi reputación y calidad.

  Business rule:
    El sistema permite visualizar, responder y analizar comentarios de los clientes sin modificar su contenido.

  @AT-US30-01 @happy_path
  Scenario: Responder una reseña
    Given que el producto P204 tiene una reseña publicada por un cliente
    And que el vendedor propietario inició sesión
    When el vendedor publica una respuesta
    Then el sistema debe mostrar la respuesta debajo de la reseña
    And debe identificarla como respuesta del vendedor

  @AT-US30-02 @integrity
  Scenario: Impedir que el vendedor edite una reseña del cliente
    Given que existe una reseña publicada por un cliente
    When el vendedor intenta modificar el texto original
    Then el sistema debe denegar la modificación
    And debe ofrecer únicamente las opciones de responder o reportar
```
## HUNF01 - `HUNF01_seguridad_sesiones_cifrado.feature`

**Ruta:** `tests/acceptance/features/no_funcionales/HUNF01_seguridad_sesiones_cifrado.feature`

```gherkin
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
```
## HUNF02 - `HUNF02_rendimiento_tiempo_respuesta.feature`

**Ruta:** `tests/acceptance/features/no_funcionales/HUNF02_rendimiento_tiempo_respuesta.feature`

```gherkin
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
```
## HUNF03 - `HUNF03_disponibilidad_confiabilidad.feature`

**Ruta:** `tests/acceptance/features/no_funcionales/HUNF03_disponibilidad_confiabilidad.feature`

```gherkin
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
```
## HUNF04 - `HUNF04_accesibilidad_compatibilidad.feature`

**Ruta:** `tests/acceptance/features/no_funcionales/HUNF04_accesibilidad_compatibilidad.feature`

```gherkin
@acceptance @Transversal_EP02_EP03 @HUNF04
Feature: HUNF04 - Accesibilidad y compatibilidad de interfaz
  Como usuario de DULCYFY, quiero utilizar las funciones esenciales desde móvil o escritorio y mediante teclado para completar mis tareas sin barreras.

  Business rule:
    Las vistas esenciales son responsivas, navegables por teclado y no presentan fallos críticos de accesibilidad.

  @AT-HUNF04-01 @responsive
  Scenario: Usar las vistas esenciales en móvil y escritorio
    Given que se prueban los tamaños de pantalla 360 por 800 y 1366 por 768
    When el usuario abre el catálogo, el detalle de producto y el formulario de restricciones
    Then no debe existir desplazamiento horizontal inesperado
    And los botones principales deben permanecer visibles y utilizables
    And el contenido no debe superponerse

  @AT-HUNF04-02 @accessibility
  Scenario: Completar el formulario usando teclado
    Given que el usuario navega únicamente con el teclado
    When completa y guarda el formulario de restricciones alimentarias
    Then todos los controles interactivos deben recibir foco visible
    And el orden del foco debe ser lógico
    And la auditoría automática no debe reportar violaciones críticas de accesibilidad
```

