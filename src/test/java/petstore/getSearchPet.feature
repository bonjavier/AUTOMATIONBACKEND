Feature: Consultar una mascota con el status

  Scenario: Consultar mascota por status
    * def responseTimeRange = { min: 10, max: 15000 }
    * call read('classpath:petstore/putUpdatePet.feature')
    * def status = petDataStatus
    * def id = petDataId

    * print '---el idPet es---',id
    * print '---el statusPet es---',status

    Given url url
    And path '/v2/pet/findByStatus'
    And param status = status
    And retry until responseStatus == 200
    When method get
    Then status 200
    And assert responseTime >= responseTimeRange.min && responseTime <= responseTimeRange.max

    * def petsByStatus = response
    * def found = karate.filter(petsByStatus, function(x){ return x.id == +id })
    * match found[0].id == id
    * match found[0].status == status

    * print '--los datos de response son -------', response
    * print '******************** RESPONSE STATUS ********************'
    * print 'Status Code:', responseStatus
    * print '******************** RESPONSE TIME *********************'
    * print 'Response Time (ms):', responseTime
    * print 'Min Expected (ms):', responseTimeRange.min
    * print 'Max Expected (ms):', responseTimeRange.max
    * print '********************************************************'