Feature: User Profile

  Scenario: View profile
    Given a normal_user exists
    And I am logged in with the created account
    When I visit my profile page
    Then I should see my username

  Scenario: Update contact number
    Given a normal_user exists
    And I am logged in with the created account
    When I visit edit profile page
    And I update my contact number
    And I press "Update"
    Then I should see "Personal information updated successfully."