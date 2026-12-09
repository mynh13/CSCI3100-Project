Feature: User Profile

  Scenario: View profile
    Given a normal_user exists
    And I am logged in with the created account
    When I visit my profile page
    Then I should see my username

  Scenario: Update personal information
    Given a normal_user exists
    And I am logged in with the created account
    When I visit edit profile page
    And I update my contact number
    And I press "Update"
    Then I should see "Personal information updated successfully."

  Scenario: Update claim
    Given a normal_user exists
    And I am logged in with the created account
    And I visit my profile page
    And a claim_pending claim exists
    When I visit edit claim page
    And I update my contact number
    And I press "Update"
    Then I should see "Claim updated successfully."