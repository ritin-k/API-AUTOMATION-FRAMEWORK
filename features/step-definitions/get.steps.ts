import { Given, When, Then } from '@cucumber/cucumber';
import { expect } from 'chai';
import { CustomWorld } from '../support/world';

Given('I have the GET API endpoint for post 1', function (this: CustomWorld) {
  this.endpoint = 'https://jsonplaceholder.typicode.com/posts/1';
});

When('I send a GET request', async function (this: CustomWorld) {
  this.response = await this.apiContext.get(this.endpoint);
});

Then('the response status code should be 200', function (this: CustomWorld) {
  expect(this.response.status()).to.equal(200);
});

Then('the response should contain post ID 1', async function (this: CustomWorld) {
  const responseBody = await this.response.json();
  expect(responseBody.id).to.equal(1);
});

Then('the response title should not be empty', async function (this: CustomWorld) {
  const responseBody = await this.response.json();
  expect(responseBody.title).to.be.a('string').and.not.empty;
});