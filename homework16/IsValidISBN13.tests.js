// Post-response tests for ISBN13
// 10 assertions: status, SOAP response body, response headers
const responseText = pm.response.text();

pm.test("Status code is 200", function () {
    pm.response.to.have.status(200);
});

pm.test("Response body is not empty", function () {
    pm.expect(responseText.length).to.be.above(0);
});

pm.test("Response has SOAP Envelope", function () {
    pm.expect(responseText).to.match(/<(?:[A-Za-z_][\w.-]*:)?Envelope\b/);
});

pm.test("Response has SOAP Body", function () {
    pm.expect(responseText).to.match(/<(?:[A-Za-z_][\w.-]*:)?Body\b/);
});

pm.test("Response has correct operation", function () {
    pm.expect(responseText).to.match(/<(?:[A-Za-z_][\w.-]*:)?IsValidISBN13Response\b/);
});

pm.test("Response has result field", function () {
    pm.expect(responseText).to.match(/<(?:[A-Za-z_][\w.-]*:)?IsValidISBN13Result\b/);
});

pm.test("Valid ISBN result is true", function () {
    pm.expect(responseText).to.match(/<(?:[A-Za-z_][\w.-]*:)?IsValidISBN13Result(?:\s[^>]*)?>\s*true\s*<\/(?:[A-Za-z_][\w.-]*:)?IsValidISBN13Result>/i);
});

pm.test("Response has no SOAP Fault", function () {
    pm.expect(responseText).not.to.match(/<(?:[A-Za-z_][\w.-]*:)?Fault\b/);
});

pm.test("Content-Type header is present", function () {
    pm.expect(pm.response.headers.has("Content-Type")).to.eql(true);
});

pm.test("Content-Type header is XML", function () {
    pm.expect(pm.response.headers.get("Content-Type")).to.match(/(?:text\/xml|application\/soap\+xml)/i);
});

