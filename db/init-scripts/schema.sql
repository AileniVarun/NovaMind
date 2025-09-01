-- Enable pgvector
CREATE EXTENSION IF NOT EXISTS vector;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    preferences JSONB DEFAULT '{}'::jsonb
);

-- Items Table
CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    type TEXT NOT NULL CHECK (type IN ('movie', 'book', 'music')),
    title TEXT NOT NULL,
    metadata JSONB DEFAULT '{}'::jsonb,
    embedding VECTOR(1536) -- pgvector column (size depends on your model)
);

-- Interactions Table
CREATE TABLE IF NOT EXISTS interactions (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id) ON DELETE CASCADE,
    item_id INT REFERENCES items(id) ON DELETE CASCADE,
    rating FLOAT CHECK (rating >= 0 AND rating <= 5),
    timestamp TIMESTAMPTZ DEFAULT NOW()
);

-- Example: index for fast vector search
CREATE INDEX IF NOT EXISTS idx_items_embedding ON items USING ivfflat (embedding vector_cosine_ops);
