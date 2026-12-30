Feature: PATCH Update Post API

  Scenario Outline: <scenario> PATCH post
    Given I configure a PATCH request for the <scenario> scenario with post ID <postId>, title "<title>", body "<body>", and user ID <userId>
    When the request is sent
    Then the response status code should be <status>
    And the response body should match the <scenario> scenario data

    Examples:
      | scenario | postId | title              | body | userId | status |
      | positive | 1      | Updated post title |      | 1      | 200    |
      | negative | 1      |                    |      | 0      | 404    |
