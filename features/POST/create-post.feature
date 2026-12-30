Feature: POST Create Post API

  Scenario Outline: <scenario> POST post
    Given I configure a POST request for the <scenario> scenario with post ID <postId>, title "<title>", body "<body>", and user ID <userId>
    When the request is sent
    Then the response status code should be <status>
    And the response body should match the <scenario> scenario data

    Examples:
      | scenario | postId | title              | body                 | userId | status |
      | positive | 1      | API Automation POC | Create a sample post | 1      | 201    |
      | negative | 1      |                    |                      | 0      | 404    |