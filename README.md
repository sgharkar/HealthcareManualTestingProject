Healthcare Application – Manual Testing Portfolio
A beginner-friendly sample project for a GitHub portfolio. It contains login test cases, healthcare SQL validation queries, and a Postman collection demonstrating CRUD API methods.
Project contents
- Login_Functionality_Test_Cases.xlsx – 30 positive, negative, security, UI, boundary and reliability test cases. Fill Actual Result, Status, Defect ID, Executed By and Execution Date during execution.
- Healthcare_SQL_Test_Queries.sql – sample SQL checks for claims, members, policies, providers and payments.
- Healthcare_Claims_API_Postman_Collection.json – sample GET, POST, PUT, PATCH and DELETE requests with basic Postman tests.
How to use the Postman collection
1. Import the JSON collection into Postman.
2. Set the baseUrl collection variable to your authorized healthcare test API URL.
3. Set claimId to an existing test claim ID.
4. Update request paths and JSON field names to match your API specification.
5. Run GET first; run POST in a test environment; then test PUT/PATCH/DELETE using test records only.
Important: https://api.example.com/v1 is a placeholder, not a live API. The collection will not work until you replace it with your own authorized test environment. Do not send real patient/member data to public demo services.
How to use the SQL file
The queries assume illustrative table and column names. Confirm the actual schema and adapt names before running. Use SELECT queries first and only use test data in an authorized environment.
Suggested GitHub repository description
Healthcare application manual testing portfolio – login test cases, SQL database validation and Postman CRUD API testing.
Suggested repository topics
manual-testing, test-cases, healthcare-testing, sql-testing, api-testing, postman, qa-portfolio
Suggested interview explanation
“I created a healthcare application testing portfolio. It includes positive and negative login scenarios, security and session checks, SQL queries to validate claims and payments, and Postman requests for GET, POST, PUT, PATCH and DELETE. I use test data and compare actual results with expected results.”


    To pick up a draggable item, press the space bar.
    While dragging, use the arrow keys to move the item.
    Press space again to drop the item in its new position, or press escape to cancel.
