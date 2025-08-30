@featureEliminar
Feature: CRUD de serverest usuario

  Background: Configuracion inicial
    * url 'https://serverest.dev'
    * def requests = read ('classpath:requests/request-pet.json')

  Scenario Outline: Crear un usuario - POST
    Given path '/usuarios'
    And header Content-Type = 'application/json'
    And request requests.casos[<caso>].crear
    When method post
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    * karate.set('idasignada', response._id)
    * if (requests.casos[<caso>].statusesperadomin==400) karate.set('idasignada', "falso")

    #DELETE
    Given path '/usuarios/'+idasignada
    And header Content-Type = 'application/json'
    When method delete
    Then assert responseStatus >= requests.casos[<caso>].statusesperadomin && responseStatus <= requests.casos[<caso>].statusesperadomax
    * match response.message == "Registro excluído com sucesso" || response.message == " Nenhum registro excluído"

    Examples:
      |caso|
      |0|
      |1|
      |2|


