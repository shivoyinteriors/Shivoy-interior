-- Shivoy Interiors Database Setup
-- Run this SQL in your Supabase SQL Editor to create the required tables

-- Create inquiries table
CREATE TABLE IF NOT EXISTS inquiries (
  id SERIAL PRIMARY KEY,
  name TEXT,
  phone TEXT,
  email TEXT,
  service TEXT,
  message TEXT,
  status TEXT DEFAULT 'new',
  next_followup_at TIMESTAMPTZ,
  internal_notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create site_sections table
CREATE TABLE IF NOT EXISTS site_sections (
  id SERIAL PRIMARY KEY,
  section_key TEXT UNIQUE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create inquiry_files table
CREATE TABLE IF NOT EXISTS inquiry_files (
  id SERIAL PRIMARY KEY,
  inquiry_id INTEGER REFERENCES inquiries(id) ON DELETE CASCADE,
  bucket TEXT,
  storage_path TEXT NOT NULL,
  original_name TEXT,
  mime_type TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Insert default site sections
INSERT INTO site_sections (section_key, is_active) VALUES
  ('hero', true),
  ('about', true),
  ('projects', true),
  ('services', true),
  ('products', true),
  ('testimonials', true),
  ('contact', true)
ON CONFLICT (section_key) DO NOTHING;

-- Enable Row Level Security (RLS)
ALTER TABLE inquiries ENABLE ROW LEVEL SECURITY;
ALTER TABLE site_sections ENABLE ROW LEVEL SECURITY;
ALTER TABLE inquiry_files ENABLE ROW LEVEL SECURITY;

-- Create policies for public access (adjust as needed for your security requirements)
-- Allow anyone to insert inquiries (for contact forms)
CREATE POLICY "Allow public to insert inquiries" ON inquiries FOR INSERT WITH CHECK (true);

-- Allow authenticated users to read inquiries
CREATE POLICY "Allow authenticated to read inquiries" ON inquiries FOR SELECT USING (auth.role() = 'authenticated');

-- Allow authenticated users to update inquiries
CREATE POLICY "Allow authenticated to update inquiries" ON inquiries FOR UPDATE USING (auth.role() = 'authenticated');

-- Allow authenticated users to delete inquiries
CREATE POLICY "Allow authenticated to delete inquiries" ON inquiries FOR DELETE USING (auth.role() = 'authenticated');

-- Allow authenticated users to read site sections
CREATE POLICY "Allow authenticated to read site_sections" ON site_sections FOR SELECT USING (auth.role() = 'authenticated');

-- Allow authenticated users to update site sections
CREATE POLICY "Allow authenticated to update site_sections" ON site_sections FOR UPDATE USING (auth.role() = 'authenticated');

-- Allow authenticated users to manage inquiry files
CREATE POLICY "Allow authenticated to manage inquiry_files" ON inquiry_files FOR ALL USING (auth.role() = 'authenticated');

-- Create storage bucket for inquiry files (if using Supabase Storage)
INSERT INTO storage.buckets (id, name, public) VALUES ('inquiry-files', 'inquiry-files', false)
ON CONFLICT (id) DO NOTHING;

-- Storage policies for inquiry files
CREATE POLICY "Allow authenticated to upload inquiry files" ON storage.objects FOR INSERT WITH CHECK (bucket_id = 'inquiry-files' AND auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated to view inquiry files" ON storage.objects FOR SELECT USING (bucket_id = 'inquiry-files' AND auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated to update inquiry files" ON storage.objects FOR UPDATE USING (bucket_id = 'inquiry-files' AND auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated to delete inquiry files" ON storage.objects FOR DELETE USING (bucket_id = 'inquiry-files' AND auth.role() = 'authenticated');