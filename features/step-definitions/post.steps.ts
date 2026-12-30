import { Given, When, Then } from '@cucumber/cucumber';
import { expect } from 'chai';
import { CustomWorld } from '../support/world';

Given('I have the POST API endpoint', function (this: CustomWorld) {
  this.endpoint = 'https://jsonplaceholder.typicode.com/posts';
});

When('I send a POST request with new post details', async function (this: CustomWorld) {
  this.response = await this.apiContext.post(this.endpoint, {
    data: {
      title: 'API Automation POC',
      body: 'This is a sample post created using Playwright and Cucumber',
      userId: 1
    }
  });
});

Then('the response status code should be 201', function (this: CustomWorld) {
  expect(this.response.status()).to.equal(201);
});

Then('the response should contain the created post title', async function (this: CustomWorld) {
  const responseBody = await this.response.json();
  expect(responseBody.title).to.equal('API Automation POC');
});

Then('the response should contain the created post ID', async function (this: CustomWorld) {
  const responseBody = await this.response.json();
  console.log('Response Body:', responseBody); // Log the response body for debugging
  expect(responseBody.id).to.exist;
});