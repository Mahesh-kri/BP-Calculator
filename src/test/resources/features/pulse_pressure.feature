Feature: Pulse pressure
  As a patient
  I want to see my pulse pressure with my result
  So that I have another indicator to discuss with my doctor

  Scenario Outline: Pulse pressure is the systolic minus the diastolic reading
    Given a systolic reading of <systolic> and a diastolic reading of <diastolic>
    When I calculate my blood pressure category
    Then the pulse pressure is <pulse>

    Examples:
      | systolic | diastolic | pulse |
      | 140      | 90        | 50    |
      | 120      | 80        | 40    |
      | 85       | 55        | 30    |
