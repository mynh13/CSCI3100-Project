
Feature: Admin manage staff

  Scenario: Create staff account
    Given a admin exists
    And I am logged in with the created account
    And I visit admin page
    When I visit create staff account page
    And I create account
    And I press "Create"
    Then I should see "Staff Account Created Successfully."