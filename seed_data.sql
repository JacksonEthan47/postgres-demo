-- seed_data.sql
-- 15 sample housing listings across 6 US cities, mix of rent and sale

INSERT INTO listings (city, state, bedrooms, bathrooms, sqft, listing_type, price, listed_date) VALUES
('Chicago', 'IL', 2, 1.5, 950, 'rent', 2400, '2026-03-15'),
('Chicago', 'IL', 3, 2.0, 1450, 'sale', 425000, '2026-03-20'),
('Chicago', 'IL', 1, 1.0, 650, 'rent', 1800, '2026-04-01'),
('Chicago', 'IL', 4, 2.5, 2100, 'sale', 685000, '2026-04-10'),
('Austin', 'TX', 2, 2.0, 1100, 'rent', 2100, '2026-03-28'),
('Austin', 'TX', 3, 2.5, 1800, 'sale', 510000, '2026-04-05'),
('Austin', 'TX', 1, 1.0, 580, 'rent', 1500, '2026-04-12'),
('Denver', 'CO', 2, 1.0, 850, 'rent', 1950, '2026-03-22'),
('Denver', 'CO', 4, 3.0, 2400, 'sale', 745000, '2026-04-08'),
('Nashville', 'TN', 3, 2.0, 1600, 'sale', 395000, '2026-03-30'),
('Nashville', 'TN', 2, 1.5, 1050, 'rent', 1850, '2026-04-15'),
('Phoenix', 'AZ', 3, 2.0, 1750, 'sale', 425000, '2026-04-02'),
('Phoenix', 'AZ', 1, 1.0, 620, 'rent', 1400, '2026-04-18'),
('Seattle', 'WA', 2, 1.0, 900, 'rent', 2650, '2026-03-25'),
('Seattle', 'WA', 3, 2.5, 1500, 'sale', 825000, '2026-04-06');