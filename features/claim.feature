Feature: Claim Lost Item

  Scenario: User submits a claim successfully
    Given a lost item exists
    And I am logged in as a normal user
    When I visit the claim page
    And I fill in claim information
    And I press "Create Claim"
    Then I should see "Successfully claim an item"

  Scenario: User submits claim without contact number
    Given a lost item exists
    And I am logged in as a normal user
    When I visit the claim page
    And I fill in claim information without contact number
    And I press "Create Claim"
    Then I should see "Contact number can't be blank"