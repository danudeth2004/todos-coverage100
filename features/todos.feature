Feature: todos
  Scenario: User want to create todo
    Given user come to see page        
    When user create todo
    Then user can see "Hello"
  Scenario: User want to update todo completed
    Given create a todo title: "test"
    And user come to see page
    When user update todo completed
    Then user can see "/" on checkbox
  Scenario: User want to delete todo
    Given create a todo title: "test"
    And user come to see page
    When user click delete todo button
    Then user cannot see "test"