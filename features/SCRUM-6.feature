Feature: New Saving Account Creation with zero balance
  In order to reduce onboarding friction
  As a bank customer
  I want to create a savings account without requiring an immediate deposit
  So that I can activate the account and fund it later.

  Background:
    Given the onboarding flow supports zero-balance savings accounts

  Scenario: Successfully create a zero-balance savings account by skipping the deposit
    Given I am on the new account creation page for a Savings account
    When I choose to skip the Initial Deposit step
    And I submit the account creation request
    Then the account should be created successfully
    And the account balance should be "0.00"
    And the account status should be "Active - Pending Funding"
    And the dashboard should display the zero balance correctly
    And a confirmation notification should be sent to the customer

  Scenario: Create a savings account with an optional initial deposit
    Given I am on the new account creation page for a Savings account
    When I enter "50.00" into the Initial Deposit field
    And I submit the account creation request
    Then the account should be created successfully
    And the account balance should be "50.00"
    And the account status should be "Active"

  Scenario: Ensure zero-balance accounts store an explicit zero instead of null
    Given I have created a new zero-balance Savings account by skipping the deposit
    When I retrieve the account record from the database
    Then the balance field should be "0.00"
    And the balance field should not be null

  Scenario: Prevent invalid zero-balance creation state when required fields are missing
    Given I am on the new account creation page for a Savings account
    When I choose to skip the Initial Deposit step
    And I omit mandatory KYC information
    And I submit the account creation request
    Then the account should not be created
    And I should see validation errors for the missing fields

  Scenario: Verify notification is triggered after zero-balance account creation
    Given I have created a new zero-balance Savings account by skipping the deposit
    Then the system should send an automated email or SMS confirming account activation and next steps
