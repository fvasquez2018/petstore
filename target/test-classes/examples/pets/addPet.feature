Feature: Add Pets
  Background:
    * url 'https://petstore.swagger.io'

    @add_successful_pet
  Scenario: Add Pet
    * def add_pet_request =
      """
      {
        "id": 0,
        "category": {
          "id": 0,
          "name": "string"
        },
        "name": "doggie",
        "photoUrls": [
          "string"
        ],
        "tags": [
          {
            "id": 0,
            "name": "string"
          }
        ],
        "status": "available"
      }
      """

    Given path '/v2/pet'
    And request add_pet_request
    When method post
    Then status 200

    * def spected_name = add_pet_request.name

    And match response.name == spected_name

    * def pet_id = response.id
