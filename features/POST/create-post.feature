Feature: POST Create Post API

  Scenario: Successfully create a new post
    Given I have the POST API endpoint
    When I send a POST request with new post details
    Then the response status code should be 201
    And the response should contain the created post title
    And the response should contain the created post ID
    
Scenario: Successfully not create a new post
    Given I have the POST API endpoint
    When I send a POST request with new post details
    Then the response status code should be 201
    And the response should contain the created post title
    And the response should contain the created post ID