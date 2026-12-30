Feature: PUT Update Post API

  Scenario Outline: <scenario> PUT post
    Given I configure a PUT request for the <scenario> scenario with post ID <postId>, title "<title>", body "<body>", and user ID <userId>
    When the request is sent
    Then the response status code should be <status>
    And the response body should match the <scenario> scenario data
    And the request post ID should equal <expectedPostId>
    And the response post ID should equal <expectedPostId> for successful responses

    Examples:
      | scenario | postId | expectedPostId | title              | body             | userId | status |
      | positive | 1      | 1              | API Automation POC | Replace the post | 1      | 200    |
      | negative | 999999 | 999999         |                    |                  | 0      | 404    |