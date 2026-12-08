
Feature: User Login

  Scenario: Normal user Login
    Given a normal_user exists
    When I visit the login page
    And I fill in my email and password
    And I press "Login"
    Then I should visit lost item page

  Scenario: Staff Login
    Given a staff exists
    When I visit the login page
    And I fill in my email and password
    And I press "Login"
    Then I should visit lost item page

  Scenario: Admin Login
    Given a admin exists
    When I visit the login page
    And I fill in my email and password
    And I press "Login"
    Then I should visit lost item page

  Scenario: Login with wrong email
    Given a admin exists
    When I visit the login page
    And I fill in my wrong email and password
    And I press "Login"
    Then I should see "Email not exist."

  Scenario: Login with wrong password
    Given a admin exists
    When I visit the login page
    And I fill in my email and wrong password
    And I press "Login"
    Then I should see "Wrong email or password."