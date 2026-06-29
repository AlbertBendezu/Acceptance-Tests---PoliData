# Proyecto: PoliData - ElectAnalysis (Grupo 5 - NRC 15804)
# Historias de usuario NO funcionales obligatorias (mayor prioridad)
# Relacion de tests: HU-068, HU-070, HU-072, HU-073

Feature: Requisitos No Funcionales
  Atributos de calidad verificables de la plataforma PoliData
  (usabilidad, rendimiento, seguridad y transparencia).

  @HU-068 @usabilidad
  Scenario: Usuario nuevo completa una consulta sin ayuda
    Given un usuario nuevo sin instrucciones previas
    When consulta por primera vez un candidato
    Then completa la tarea en un maximo de tres pasos
    And no requiere ayuda externa

  @HU-070 @rendimiento
  Scenario: La ficha de un candidato carga en menos de 3 segundos
    Given una conexion a internet estandar
    When el usuario consulta la ficha de un candidato
    Then la pagina carga en un tiempo no mayor a 3 segundos

  @HU-072 @seguridad
  Scenario: Los datos sensibles viajan cifrados
    Given datos personales o de pago del usuario
    When se transmiten entre el usuario y la plataforma
    Then viajan cifrados mediante el protocolo HTTPS/TLS

  @HU-072 @seguridad
  Scenario: Se bloquea un acceso no autorizado
    Given un intento de acceso no autorizado
    When el intento se produce
    Then el sistema lo bloquea
    And registra el evento

  @HU-073 @transparencia
  Scenario: Cada dato muestra su fuente oficial
    Given cualquier dato mostrado en la plataforma
    When el usuario lo visualiza
    Then se identifica su fuente oficial de origen

  @HU-073 @transparencia
  Scenario: La metodologia se enlaza en el semaforo y los resumenes con IA
    Given el semaforo de antecedentes o un resumen generado con IA
    When se presenta al usuario
    Then se enlaza la metodologia publica que lo sustenta
