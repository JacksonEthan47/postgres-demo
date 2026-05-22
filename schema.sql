-- schema.sql
-- Schema for the housing listings demo database
-- Demonstrates Postgres-specific features: SERIAL, NUMERIC, CHECK constraints

CREATE TABLE listings (
    id SERIAL PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(2) NOT NULL,
    bedrooms INT,
    bathrooms NUMERIC(3,1),
    sqft INT,
    listing_type VARCHAR(20) CHECK (listing_type IN ('rent', 'sale')),
    price NUMERIC(12,2),
    listed_date DATE
);