
Feature: GET Post API

  Scenario: Successfully retrieve a post
    Given I have the GET API endpoint for post 1
    When I send a GET request
    Then the response status code should be 200
    And the response should contain post ID 1
    And the response title should not be empty
