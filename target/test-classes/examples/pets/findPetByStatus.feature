Feature: Find Pet By Status
  Background:
    * url 'https://petstore.swagger.io'

  Scenario: Find Pet By Status

    Given path '/v2/pet/findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
