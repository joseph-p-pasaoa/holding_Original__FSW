/*
API tests | HOLDING Web App
Needs the seeded database: psql -f ../database/holding_db.sql
*/


const assert = require('node:assert/strict');
const { once } = require('node:events');
const { after, before, describe, it } = require('node:test');

const app = require('./app.js');
const db = require('./db.js');

const newUser = { username: 'test_new_user', password: 'local-test-only', firstname: 'Test', lastname: 'User', age: 30 };
const removeNewUser = () => db.none('DELETE FROM users WHERE username = $1', [newUser.username]);

let server;
let baseUrl;

const get = (path) => fetch(`${baseUrl}${path}`);
const post = (path, body) => fetch(`${baseUrl}${path}`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify(body)
});

before(async () => {
  server = app.listen(0, '127.0.0.1');
  await once(server, 'listening');
  baseUrl = `http://127.0.0.1:${server.address().port}`;
  await removeNewUser();
});

after(async () => {
  await removeNewUser();
  server.close();
  await db.$pool.end();
});

describe('security headers', () => {
  it('are sent with every response', async () => {
    const response = await get('/nope');
    assert.equal(response.headers.get('x-content-type-options'), 'nosniff');
    assert.ok(response.headers.get('content-security-policy'));
    assert.equal(response.headers.get('x-powered-by'), null);
  });
});

describe('read routes', () => {
  const paths = [
    '/users', '/users/1', '/users/holds', '/users/holds/1', '/holds/1', '/events',
    '/comments', '/comments/posts/1', '/posts/1', '/likes/posts/1/2',
    '/albums/1', '/photos/albums/1', '/sw/userholds/1', '/userHolds'
  ];

  for (const path of paths) {
    it(`GET ${path} answers without any password`, async () => {
      const response = await get(path);
      const text = await response.text();
      assert.equal(response.status, 200);
      assert.doesNotMatch(text, /"password"|There was an error|All Errors/);
    });
  }

  it('answers 404 for an unknown route', async () => {
    const response = await get('/nope');
    assert.equal(response.status, 404);
  });
});

describe('likes', () => {
  const likes = 'FROM likes WHERE liker_id = 1 AND post_id = 1';

  it('counts one like per person on a post', async () => {
    await post('/likes/posts/1/1', {});
    await post('/likes/posts/1/1', {});

    const { total } = await db.one(`SELECT count(*)::int AS total ${likes}`);
    await db.none(`DELETE ${likes}`);
    assert.equal(total, 1);
  });
});

describe('holds', () => {
  it('stores no hold password as plain text', async () => {
    const rows = await db.any('SELECT password FROM holds');
    assert.ok(rows.length > 0);
    rows.forEach(({ password }) => assert.match(password, /^[0-9a-f]{32}:[0-9a-f]{128}$/));
  });
});

describe('account deletion', () => {
  it('has no API route, so a request cannot delete a user', async () => {
    const response = await fetch(`${baseUrl}/users/1`, { method: 'DELETE' });
    assert.equal(response.status, 404);

    const { total } = await db.one('SELECT count(*)::int AS total FROM users WHERE user_id = 1');
    assert.equal(total, 1);
  });
});

describe('logins', () => {
  it('returns the user id for a correct password', async () => {
    const response = await post('/users/login', { username: 'notsheik', password: 'Wisdom' });
    assert.equal(response.status, 200);
    assert.deepEqual((await response.json()).body, { user_id: 1 });
  });

  it('rejects a wrong password, an unknown user and missing fields', async () => {
    for (const body of [{ username: 'notsheik', password: 'wrong' }, { username: 'nobody', password: 'x' }, {}]) {
      const response = await post('/users/login', body);
      assert.equal(response.status, 401);
    }
  });

  it('registers a user once, stores a hash and lets them log in', async () => {
    assert.equal((await post('/users', newUser)).status, 200);
    assert.equal((await post('/users', newUser)).status, 409);

    const { password } = await db.one('SELECT password FROM users WHERE username = $1', [newUser.username]);
    assert.notEqual(password, newUser.password);
    assert.equal((await post('/users/login', newUser)).status, 200);
  });
});
