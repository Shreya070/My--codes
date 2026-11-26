Feature: To test the get end point of the application


Background: 
 * url baseUrl

Scenario: To get all the data from application in JSON format

 Given  path 'recipes/all'
 And header Accept ='application/json'
 When method GET # Send the get request 
 Then status 200 # the status code response should be 200
 And match $ ==read('recipes.json')