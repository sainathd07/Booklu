-- Insert dummy authors
INSERT INTO public.authors (id, name, bio)
VALUES
  ('11111111-1111-1111-1111-111111111111', 'Sri Sri', 'Srirangam Srinivasa Rao, popularly known as Sri Sri, was a Telugu poet and lyricist. He was the first true modern Telugu poet.'),
  ('22222222-2222-2222-2222-222222222222', 'Satyam Sankaramanchi', 'Satyam Sankaramanchi was a storyteller, born in Amaravati. His stories are world-renowned for their realistic portrayal of life.'),
  ('33333333-3333-3333-3333-333333333333', 'Viswanatha Satyanarayana', 'A prominent Telugu writer and a recipient of the Jnanpith Award, known for his classical and monumental works.')
ON CONFLICT (id) DO NOTHING;

-- Insert dummy publishers
INSERT INTO public.publishers (id, name)
VALUES
  ('44444444-4444-4444-4444-444444444441', 'Emesco Books'),
  ('44444444-4444-4444-4444-444444444442', 'Navodaya Publishers'),
  ('44444444-4444-4444-4444-444444444443', 'Vishalandhra Publishing House')
ON CONFLICT (id) DO NOTHING;

-- Insert dummy books
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured)
VALUES
  (
    '55555555-5555-5555-5555-555555555551', 
    'Maha Prasthanam', 
    'Maha Prasthanam is an anthology of poems by Telugu poet Sri Sri. It is widely considered an epic of modern Telugu poetry and a masterpiece of the progressive movement.', 
    '11111111-1111-1111-1111-111111111111', 
    '44444444-4444-4444-4444-444444444441', 
    ARRAY['Poetry', 'Modern Classic'], 
    1950, 
    'Telugu', 
    160, 
    'https://images-na.ssl-images-amazon.com/images/I/81IIf12gL6L.jpg', 
    'https://amazon.in', 
    TRUE
  ),
  (
    '55555555-5555-5555-5555-555555555552', 
    'Amaravati Ki Kathalu', 
    'Amaravati Ki Kathalu is a collection of 100 short stories. It captures the essence, culture, and lives of the people in the village of Amaravati.', 
    '22222222-2222-2222-2222-222222222222', 
    '44444444-4444-4444-4444-444444444442', 
    ARRAY['Short Stories', 'Fiction'], 
    1978, 
    'Telugu', 
    450, 
    'https://images-na.ssl-images-amazon.com/images/I/81IIf12gL6L.jpg', 
    'https://amazon.in', 
    TRUE
  ),
  (
    '55555555-5555-5555-5555-555555555553', 
    'Veyi Padagalu', 
    'Veyi Padagalu is an epic Telugu novel by Viswanatha Satyanarayana. It beautifully explores the cultural and social changes in Indian society during the British colonial period.', 
    '33333333-3333-3333-3333-333333333333', 
    '44444444-4444-4444-4444-444444444443', 
    ARRAY['Novel', 'Historical Fiction'], 
    1934, 
    'Telugu', 
    990, 
    'https://images-na.ssl-images-amazon.com/images/I/81IIf12gL6L.jpg', 
    'https://amazon.in', 
    FALSE
  )
ON CONFLICT (id) DO NOTHING;