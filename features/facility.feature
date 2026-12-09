
Feature: Staff manage claims and lost items

  Scenario: Staff create new lost item by adding new category
    Given a staff exists
    And I login as a staff
    And I visit the facility page
    When I visit the lost item create page
    And I fill in the information
    And I fill in new category
    And I press "Create Lost item"
    Then I should see "Successfully add a new item"

  Scenario: Staff create new lost item by selecting category
    Given a staff exists
    And I login as a staff
    And I visit the facility page
    And a category clothing exists
    When I visit the lost item create page
    And I fill in the information
    And I select clothing as a category
    And I press "Create Lost item"
    Then I should see "Successfully add a new item"

  Scenario: Staff edit lost item
    Given a staff exists
    And I login as a staff
    And a lost item exists
    And I visit the facility page
    When I visit the lost item edit page
    And I change the description
    And I press "Update"
    Then I should see "Lost item updated successfully."

  Scenario: Staff accept a claim
    Given a staff exists
    And I login as a staff
    And a claim_pending claim exists
    When I visit the facility page
    And I press "Accepted"
    Then I should see "Claim accepted."

  Scenario: Staff reject a claim
    Given a staff exists
    And I login as a staff
    And a claim_pending claim exists
    When I visit the facility page
    And I press "Rejected"
    Then I should see "Claim rejected."

  Scenario: Staff make a claim as collected
    Given a staff exists
    And I login as a staff
    And a collecting claim exists
    When I visit the facility page
    And I press "Collected"
    Then I should see "Claim collected."