CREATE TABLE events(
  id	INTEGER PRIMARY KEY,
  title TEXT NOT NULL,
  date	TEXT NOT NULL,
  capacity INTEGER CHECK (capacity > 0)
);
CREATE TABLE users(
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL
);
CREATE TABLE registrations(
	id INTEGER PRIMARY KEY,
  	event_id INTEGER REFERENCES events(id),
  	user_id INTEGER REFERENCES users(id),
  	UNIQUE (event_id, user_id)
);