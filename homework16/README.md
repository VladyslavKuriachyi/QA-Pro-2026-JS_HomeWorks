# Homework 16 - Book ISBN Numbers - SOAP API

## What is included

- `Book_ISBN_Numbers_HW16.postman_collection.json` - two POST requests with 10 Post-response tests for each request.
- `Book_ISBN_Numbers_HW16.postman_environment.json` - SOAP URL and two known valid ISBN values.
- `IsValidISBN10.tests.js` and `IsValidISBN13.tests.js` - separate copies of the Postman assertions, for reviewing them in Git.

## How to run

1. In Postman, use Import and select the collection and environment JSON files.
2. Select environment `Book ISBN Numbers HW16`.
3. Open `Book ISBN Numbers HW16`, click Run, choose Functional / Local, set Iterations = 1, and click Start run.
4. There should be two requests and 20 tests in total (10 per request).
5. Confirm both HTTP responses are 200, each result is `true`, and 20 test assertions pass.
6. If the service is unreachable on HTTP, you can try `https://webservices.daehosting.com/services/isbnservice.wso` for `soapUrl`, but the HTTPS endpoint has not been verified by this package.

## What these SOAP APIs do

The source Postman folder `Book ISBN Numbers` contains `Is Valid ISBN10 Number` and `Is Valid ISBN13 Number`. They validate ISBN checksums and return `true` or `false`. They do NOT return book title, author or other metadata. The assignment wording about retrieving information about a book does not match the two supplied operations. For book metadata a separate service would be needed.

## Assertions on each request

1. HTTP status is 200.
2. Response body is not empty.
3. SOAP Envelope exists.
4. SOAP Body exists.
5. Correct operation response element exists.
6. Result element exists.
7. The known valid ISBN is reported as true.
8. SOAP Fault is absent.
9. Response Content-Type header exists.
10. Response Content-Type indicates XML.

## Notes

- SOAP server behavior has NOT been executed and verified in this package. The requests and tests are based on the published SOAP 1.1 examples and response schemas.
- If the response is different or the old SOAP service is unavailable, capture the real HTTP response and error before changing expected results. Do not change assertions just to make tests green.
- The scripts use simple pm.test, pm.expect, basic regex checks and response headers.
- No credentials or sensitive values are stored.

## Original references

- https://www.postman.com/cs-demo/public-soap-apis/folder/p2or1fu/book-isbn-numbers
- https://webservices.daehosting.com/services/isbnservice.wso?op=IsValidISBN10
- https://webservices.daehosting.com/services/ISBNService.wso?op=IsValidISBN13
- https://learning.postman.com/docs/use/send-requests/protocols/soap/making-soap-requests/

## Git submission

Copy this `homework16` directory into your existing local homework repository. Use the Git commands from `Git_commands.txt` in the root of the download package. If you have uncommitted unrelated changes, inspect and save them before switching branches.
