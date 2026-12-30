import { setWorldConstructor, World } from '@cucumber/cucumber';
import { APIRequestContext, APIResponse } from 'playwright';

export class CustomWorld extends World {
  apiContext!: APIRequestContext;
  response!: APIResponse;
  endpoint!: string;
}

setWorldConstructor(CustomWorld);