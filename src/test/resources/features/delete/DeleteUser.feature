Feature: Delete GoRest user via DELETE

  Background:
    * url 'https://gorest.co.in/public/v2/users'
    * header Authorization = 'Bearer <YOUR_TOKEN>'
    * header Content-Type = 'application/json'

  Scenario: Delete user
    # Remplace userId par l'ID de l'utilisateur à supprimer
    * def userId = 1234
    Given url 'https://gorest.co.in/public/v2/users/' + userId
    When method delete
    Then status 204
    And print 'User deleted with ID:', userId

  Scenario: Verify user deletion
    Given url 'https://gorest.co.in/public/v2/users/' + userId
    When method get
    Then status 404
    And match response.message == 'Resource not found'
    And print 'Verified deletion for user ID:', userId
