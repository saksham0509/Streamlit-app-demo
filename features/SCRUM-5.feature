Feature: New Savings Account Creation with minimum balance
  In order to open a savings account correctly
  As a bank customer
  I want the onboarding flow to require and validate an initial deposit against the account-type minimum, create the account as active, and record the deposit transaction.

  Background:
    Given the bank offers account types with defined minimum opening balances

  Scenario: Create a savings account with an initial deposit equal to the minimum balance
    Given I am on the new account creation page for a Savings account
    When I enter "100.00" into the Initial Deposit field
    And I submit the account creation request
    Then the account should be created successfully
    And the account status should be "Active"
    And the ledger should contain a credit transaction for "100.00"
    And a unique Transaction ID should be generated for the initial deposit
    And the audit trail should record the transaction linked to the new Account ID and my User ID

  Scenario: Reject account creation when the initial deposit is below the required minimum
    Given I am on the new account creation page for a Savings account
    When I enter "50.00" into the Initial Deposit field
    And I submit the account creation request
    Then account creation should be prevented
    And I should see an error message containing "Initial deposit is below the required minimum"

  Scenario: Reject account creation when the initial deposit value is not numeric or has too many decimal places
    Given I am on the new account creation page for a Savings account
    When I enter "100.999" into the Initial Deposit field
    And I submit the account creation request
    Then account creation should be prevented
    And I should see a validation error for the Initial Deposit field

  Scenario: Ensure account creation is rolled back if the deposit service fails
    Given I am on the new account creation page for a Savings account
    And the deposit service is unavailable
    When I enter "150.00" into the Initial Deposit field
    And I submit the account creation request
    Then the account should not be created
    And I should see a retry error message
    And no ledger transaction should be recorded

  Scenario: Create a savings account with a valid initial deposit greater than the minimum balance
    Given I am on the new account creation page for a Savings account
    When I enter "150.00" into the Initial Deposit field
    And I submit the account creation request
    Then the account should be created successfully
    And the account status should be "Active"
    And the ledger should contain a credit transaction for "150.00"
    And a unique Transaction ID should be generated
