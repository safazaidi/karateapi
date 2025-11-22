@Get
Feature: Get Api Demo


  # Simple get request
  Scenario: Get Demo 1
   Given url 'https://reqres.in/api/users?page=2'
   When method GET
   Then status 200
   And print response
   And print responseStatus
   And print responseTime
   And print responseHeaders
   And print responseCookies

   Scenario: Get Demo 2
   Given url 'https://reqres.in/api/users?page=1'
   # And header Authorization = 'Bearer ' + token 
   When method GET
   Then status 401
   And print response
   
   
