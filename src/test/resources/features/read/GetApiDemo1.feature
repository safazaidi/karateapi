@Get
Feature: Get api demo

  Background: 
    * url 'https://reqres.in/api'
    * header Accept = 'application/json'

  # Simple get request
  Scenario: Get Demo 1
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response
    And print responseStatus
    And print responseTime
    And print responseHeaders
    And print responseCookies

  # Get with background
  Scenario: Get Demo 2
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response

  # Get with params
  Scenario: Get Demo 3
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response

  # Get with assertions
  Scenario: Get Demo 4
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response
    And match response.data[0].first_name != null
    And assert response.data.length == 6
    And match $.data[5].id == 12
    And match response.data[2].last_name == Funke
    # Verify that the response contains the expected fields
    And match response.per_page == '#number'
    And match response.total == '#number'
    
     
    # Verify user in the list
    And match response.data[0] contains { email: '#String' }
    
    #Get with fuzzy matchers
     Scenario: Get Demo 5
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And print response
    And match response == 
    """
    {
    page: 2,
  per_page: '#number',
  total: '#number',
  total_pages: '#number',
  data:'#[]',
  support:{
  url: '#String',
  text: '#String'
  }
  
    } 
    
   
    """
    
    #Get with fuzzy for users in the list 
    And match each reponse.data == 
    {
    
    id: '#number',
   email: '#String',
   first_name: '#String',
   last_name: '#String',
   avatar: '#String' 
    
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
   
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
