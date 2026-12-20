import assert from 'node:assert/strict';
import type { VercelRequest, VercelResponse } from '@vercel/node';
import handler from '../api/health.js';

const SECRET = 'test-health value';
process.env.HEALTH_CHECK_SECRET = SECRET;

async function test(name: string, fn: () => Promise<void>): Promise<void> {
  try {
    await fn();
    console.log(`ok - ${name}`);
  } catch (err) {
    console.error(`fail - ${name}`);
    throw err;
  }
}

/** Calls the handler and returns true when it answers with the config flags. */
async function isDeep(
  headers: Record<string, string | string[]>,
): Promise<boolean> {
  let status = 0;
  let body: Record<string, unknown> = {};
  const res = {
    status(code: number) {
      status = code;
      return this;
    },
    json(value: Record<string, unknown>) {
      body = value;
      return this;
    },
  };
  await handler(
    { method: 'GET', headers } as unknown as VercelRequest,
    res as unknown as VercelResponse,
  );
  assert.equal(status, 200);
  assert.equal(body.ok, true);
  return 'githubConfigured' in body;
}

await test('accepts the secret as a bearer token', async () => {
  assert.equal(await isDeep({ authorization: `Bearer ${SECRET}` }), true);
  assert.equal(await isDeep({ authorization: `bearer ${SECRET}` }), true);
  assert.equal(await isDeep({ authorization: `  BEARER \t ${SECRET}  ` }), true);
  assert.equal(await isDeep({ authorization: [`Bearer ${SECRET}`] }), true);
});

await test('accepts the secret in x-health-secret', async () => {
  assert.equal(await isDeep({ 'x-health-secret': SECRET }), true);
});

await test('rejects anything else', async () => {
  for (const authorization of [
    '',
    'Bearer',
    'Bearer ',
    SECRET,
    `Bearer${SECRET}`,
    `Bearers ${SECRET}`,
    `Basic ${SECRET}`,
    `Bearer x${SECRET}`,
    `Bearer ${SECRET}x`,
  ]) {
    assert.equal(await isDeep({ authorization }), false, authorization);
  }
  assert.equal(await isDeep({}), false);
});

await test('handles long runs of whitespace quickly', async () => {
  const started = performance.now();
  const authorization = `Bearer ${' '.repeat(200_000)}x\ny`;
  assert.equal(await isDeep({ authorization }), false);
  assert.ok(performance.now() - started < 1000);
});

console.log('all health auth tests passed');
