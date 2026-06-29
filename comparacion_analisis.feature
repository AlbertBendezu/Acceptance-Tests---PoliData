# Proyecto: PoliData - ElectAnalysis (Grupo 5 - NRC 15804)
# Epica de core business: EP-003 - Comparacion y Analisis Electoral
# Relacion de tests: HU-020 a HU-025

Feature: Comparacion y Analisis Electoral
  Como votante quiero comparar y analizar candidatos
  para identificar diferencias relevantes entre las opciones.

  @HU-020
  Scenario: Comparar dos candidatos lado a lado
    Given dos candidatos seleccionados
    When el usuario activa la comparacion
    Then visualiza la informacion de ambos candidatos lado a lado

  @HU-020
  Scenario: Respetar el limite maximo del comparador
    Given el comparador con cuatro candidatos agregados
    When el usuario intenta agregar un quinto candidato
    Then el sistema impide agregarlo
    And se informa que el limite maximo es de cuatro candidatos

  @HU-021
  Scenario: Comparar propuestas por eje tematico
    Given dos candidatos en comparacion
    When el usuario consulta sus propuestas
    Then las propuestas se muestran organizadas por eje tematico para cada candidato

  @HU-022
  Scenario Outline: Visualizar el semaforo de antecedentes
    Given un candidato con nivel de antecedentes "<nivel>"
    When el usuario visualiza su indicador de antecedentes
    Then se muestra el semaforo en color "<color>"

    Examples:
      | nivel    | color  |
      | ninguno  | verde  |
      | leve     | ambar  |
      | grave    | rojo   |

  @HU-022
  Scenario: Consultar la metodologia del semaforo
    Given el indicador de semaforo de un candidato
    When el usuario selecciona el indicador
    Then accede a la metodologia publica que sustenta el color asignado

  @HU-023
  Scenario: Visualizar los indicadores de analisis
    Given un candidato
    When el usuario accede a la seccion de analisis
    Then visualiza indicadores de antecedentes, financiamiento y asistencia en formato visual

  @HU-024
  Scenario: Comparar las posiciones de los candidatos sobre un tema
    Given el tema "educacion"
    When el usuario selecciona el tema
    Then se muestra la posicion de cada candidato sobre ese tema

  @HU-025
  Scenario: Consultar la orientacion ideologica
    Given un candidato
    When el usuario consulta su orientacion ideologica
    Then se muestra su posicion en un espectro politico
    And se muestra la fuente correspondiente
