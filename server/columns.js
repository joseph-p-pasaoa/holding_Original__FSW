/*
Columns that are safe to send to the browser (never passwords) | HOLDING Web App
*/


const USER_COLUMNS = 'users.user_id, users.username, users.firstname, users.lastname, users.age, users.avatar';
const HOLD_COLUMNS = 'holds.hold_id, holds.description, holds.max_users, holds.name';


module.exports = { USER_COLUMNS, HOLD_COLUMNS };
