
@Limpiador
Feature: Eliminar todos los correos de prueba

  Background: Configuracion inicial
    * url 'https://serverest.dev'

  Scenario: Eliminar todos los correos de prueba

    #GET
    Given path '/usuarios'
    And header Content-Type = 'application/json'
    When method get
    Then assert responseStatus >= 200 && responseStatus <= 299
    * def usuarios = response.usuarios
    * def usuariosPrueba = karate.filter(usuarios, function(u){ return u.email.endsWith('@prueba.com') })
    * karate.forEach(usuariosPrueba, function(u){  karate.call('Limpiadoreliminar.feature',{id: u._id}) })
