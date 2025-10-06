Feature: Consultar una mascota con el id

  Scenario: Llamar al feature de crear la mascota y luego Buscar esa mascota por id
    * def responseTimeRange = { min: 10, max: 15000 }
    * def result = call read('classpath:petstore/postAddPet.feature')
    * def petId = karate.get('result.petId', 1)
    Given url url
    And path '/v2/pet/' + petId
    And retry until responseStatus == 200
    When method get
    Then status 200
    And assert responseTime >= responseTimeRange.min && responseTime <= responseTimeRange.max
    * def response_petId = response
    * karate.set('pet', response_petId)
    * print '******************** RESPONSE STATUS ********************'
    * print 'Status Code:', responseStatus
    * print '******************** RESPONSE TIME *********************'
    * print 'Response Time (ms):', responseTime
    * print 'Min Expected (ms):', responseTimeRange.min
    * print 'Max Expected (ms):', responseTimeRange.max
    * print '********************************************************'