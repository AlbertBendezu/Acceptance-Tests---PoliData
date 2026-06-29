# Proyecto: PoliData - ElectAnalysis (Grupo 5 - NRC 15804)
# Epica de core business: EP-002 - Consulta de Candidatos
# Relacion de tests: HU-010 a HU-019

Feature: Consulta de Candidatos
  Como ciudadano quiero consultar el perfil completo de cada candidato
  para tomar una decision electoral informada.

  @HU-010
  Scenario: Consultar el perfil de un candidato con datos completos
    Given un candidato registrado con su informacion general y trayectoria
    When el usuario abre el perfil del candidato
    Then visualiza su trayectoria e informacion general

  @HU-010
  Scenario: Perfil con un dato no disponible
    Given un candidato cuyo campo de trayectoria no esta disponible
    When el usuario abre el perfil del candidato
    Then el campo de trayectoria muestra "Informacion no disponible"

  @HU-011
  Scenario: Consultar la hoja de vida con su fuente oficial
    Given un candidato con hoja de vida registrada
    When el usuario consulta su hoja de vida
    Then visualiza su formacion academica
    And se muestra el enlace a la fuente oficial

  @HU-012
  Scenario: Consultar antecedentes con su fuente
    Given un candidato con antecedentes judiciales registrados
    When el usuario consulta sus antecedentes
    Then visualiza la lista de antecedentes
    And cada antecedente muestra su fuente oficial

  @HU-012
  Scenario: Candidato sin antecedentes registrados
    Given un candidato sin antecedentes en fuentes oficiales
    When el usuario consulta sus antecedentes
    Then se muestra el mensaje "Sin antecedentes registrados en fuentes oficiales"

  @HU-013
  Scenario: Consultar el financiamiento de campana
    Given un candidato con informacion de financiamiento
    When el usuario consulta su financiamiento de campana
    Then visualiza el origen de los recursos
    And visualiza el uso de los recursos

  @HU-014
  Scenario: Visualizar las propuestas organizadas por tema
    Given un candidato con plan de gobierno registrado
    When el usuario consulta sus propuestas
    Then visualiza el plan de gobierno organizado por temas

  @HU-015
  Scenario Outline: Filtrar candidatos por region
    Given un listado de candidatos de distintas regiones
    When el usuario aplica el filtro por la region "<region>"
    Then solo se muestran candidatos de la region "<region>"

    Examples:
      | region   |
      | Lima     |
      | Arequipa |
      | Cusco    |

  @HU-015
  Scenario: Filtrar candidatos sin coincidencias
    Given un listado de candidatos
    When el usuario aplica un filtro sin coincidencias
    Then se muestra el mensaje "No se encontraron candidatos"

  @HU-016
  Scenario: Buscar un candidato existente por nombre
    Given el buscador de candidatos
    When el usuario ingresa el nombre de un candidato existente
    Then se muestran las coincidencias en un tiempo no mayor a 3 segundos

  @HU-016
  Scenario: Buscar un nombre inexistente
    Given el buscador de candidatos
    When el usuario ingresa un nombre que no existe
    Then se muestra el mensaje "Sin resultados"

  @HU-017
  Scenario: Visualizar la ficha unica del candidato
    Given un candidato
    When el usuario abre su ficha
    Then visualiza en una sola vista su perfil, propuestas, antecedentes y financiamiento

  @HU-018
  Scenario: Generar el resumen del plan de gobierno con IA
    Given un plan de gobierno extenso
    When el usuario solicita el resumen con IA
    Then se muestra un resumen simplificado del contenido
    And el resumen incluye un aviso de que fue generado por IA
    And el resumen enlaza el documento oficial de origen

  @HU-019
  Scenario: Activar el modo de lectura simplificada
    Given un contenido tecnico-legal
    When el usuario activa el modo de lectura simplificada
    Then el texto se presenta en lenguaje sencillo
    And se preserva el sentido original del contenido
