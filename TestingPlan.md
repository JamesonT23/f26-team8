**Project Name:** MealPrep Match 
**Version:** 5
**Date:**  12/8/2026
**Purpose:** Making a meal plan subscription service.

## Actors
- Provider P: Chef
- Customer C: Consumer
- Service S: Server

## Use Cases
#### 1. Customer: US‑CUST‑001 — Register & manage profile
1. Customer C1 logs in for the first time and creates a profile.
2. C1 edits their profile to add preferences.
3. C1 exits.

#### 2. Browse meals by diet tag/category
1. Customer C1 browses meals based on tags
2. C1 sees meals they want and doesn't see what they don't want to see.

#### 3. Add meals to plan
1. Customer C1 adds meals to plan
2. C1 can check their plan to see what they've added.

#### 4. Write reviews
1. Customer C1 can write reviews based on what meals they've had
2. The reviews show up after being written.

#### 5. Provider: Register with valid credentials 
1. Provider P1 creates a chef account
2. P1 is able to now log into their chef account whenever.

#### 6. Provider: Provide Mealplan options in catalog
1. Provider P1 adds meals to catalog of meals
2. P1 can see newly added meal in pantry

#### 7. Provider: Have details about the chef
1. Provider P1 can add details about themselves
2. The about me page can then be viewed

#### 8. Provider: Display Nutritional Details
1. Provider P1 clicks on a specific meal
2. P1 should be able to see nutritional details about that meal

## CROSS-CUTTING TEST SCENARIOS (Non-Functional Requirements)

### Performance Requirements

**Scenario P1: Discover page response time < 1.5 seconds**
- **Setup:** Server under typical load
- **Steps:**
  1. Measure response time for "Browse" page load with 5 active providers, 10+ services
  2. Repeat 10 times
- **Expected Outcome:** 95% of requests ≤ 1.5 seconds

**Scenario P2:**
- **Setup:** Server when adding a meal
- **Steps:**
  1. Add a meal a few times to show little latency 
  2. Repeat 10 times.
- **Expected Outcome:** 95% of requests <= 1.5 seconds. 

### Security & Privacy Requirements

**Scenario S1:**
- **Setup:** Bars unauthorized access of accounts.
- **Steps:**
  1. Make a new account.
  2. Show that it only shows information of that account.
- **Expected Outcome:** 

### Usability Requirements

**Scenario U1:**
- **Setup:** Invalid Credentials gets rejected.
- **Steps:**
  1. Input incorrect credentials.
  2. Get shown an error message.
- **Expected Outcome:** 

**Scenario U2:**
- **Setup:** Duplicate meals get rejected
- **Steps:**
  1. C1 adds a meal to their plan
  2. If C1 adds another of that meal to their plan, the request gets denied.
- **Expected Outcome:** 