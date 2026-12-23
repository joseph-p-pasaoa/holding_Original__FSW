# Holding (a full-stack web app)

*holDING is a massive social network consisting of micro social networks intersecting at the users, for the users.*

![Landing Page Screenshot](./readme/landing_screenshot.png)

## Developers
+ [Douglas MacKrell](https://github.com/DouglasMacKrell)
+ [Briahana Maugé](https://github.com/Briahana-Mauge)
+ [Joseph P. Pasaoa](https://github.com/joseph-p-pasaoa)
+ [Kathy Puma](https://github.com/KathyPuma)

## Roles
+ Tech Lead, Project Manager, Head of UI/UX, PR Review Chief

## Project History
We built holDING as a team in 2019. In 2026, Joseph updated it: Node 24, Express 5, pg-promise 12 and axios 1. The update also moved the login check to the server, hashed user passwords, stopped the API from returning them, fixed an HTML injection through usernames, and added tests and CI. The design and features are otherwise the team's originals.

The original code is at the [`original-2019`](https://github.com/joseph-p-pasaoa/holding_Original__FSW/tree/original-2019) tag.

## Tech
+ PostgreSQL
+ Express.js 5
+ Node.js 24
+ JavaScript
+ HTML5
+ CSS3
+ CORS
+ Pg-Promise
+ Axios
+ Git / Github
+ Trello

## Setup
+ To run this project, using PostgreSQL, Node 24 or later and npm, install the seeded database and server:
  ```
  $ cd server
  $ npm run quick_install
  ```
+ Then using your browser open the landing page:
  ```
  $ cd ../client
  $ open index.html
  ```
+ Demo logins are listed in [the database script](./database/holding_db.sql)
+ With the database seeded, run the tests with `npm test` in `server`

## Security Note
This is a local demo. It has no sessions: any request can act as any user, and the `user_id sim` box does that on purpose. The server listens on localhost only. The API has no route that deletes a user. Do not deploy it as it is.

---