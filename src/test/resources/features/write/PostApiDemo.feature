@Post
Feature: Post Api Demo

  Background: 
    * url 'https://automationexercise.com/api'
    * header Accept = 'application/json'

  Scenario: Post Demo 1
    Given path '/productsList'
    When method POST
    Then status 200
    And print response

  Scenario: Post Demo 2
    Given path '/createAccount'
    When method POST
    Then status 200
    And print response
