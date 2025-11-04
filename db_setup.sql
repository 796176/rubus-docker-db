CREATE TABLE media (
	id text PRIMARY KEY DEFAULT gen_random_uuid(),
	title text NOT NULL,
	duration integer NOT NULL,
	media_content_uri text NOT NULL,
	title_tsvector tsvector GENERATED ALWAYS AS (to_tsvector('english', title)) STORED
);
