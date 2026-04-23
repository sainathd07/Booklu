const fs = require('fs');

const authors = Array.from({length: 10}, (_, i) => ({
  id: `11111111-1111-1111-1111-${String(i+1).padStart(12, '0')}`,
  name: `Author ${i+1}`,
  bio: `Bio for author ${i+1}`
}));

const publishers = Array.from({length: 5}, (_, i) => ({
  id: `22222222-2222-2222-2222-${String(i+1).padStart(12, '0')}`,
  name: `Publisher ${i+1}`
}));

const images = [
  'https://images-na.ssl-images-amazon.com/images/I/81IIf12gL6L.jpg',
  'https://m.media-amazon.com/images/I/51A+-kOOHLL._SY344_BO1,204,203,200_.jpg',
  'https://m.media-amazon.com/images/I/51lJ9mU69lL._SY344_BO1,204,203,200_.jpg',
  'https://m.media-amazon.com/images/I/51a2T1q5ZlL._SY344_BO1,204,203,200_.jpg',
  'https://m.media-amazon.com/images/I/51n+W2XN6ZL._SY344_BO1,204,203,200_.jpg'
];

const genres = ['Fiction', 'Non-fiction', 'Mystery', 'Thriller', 'Romance', 'Historical Fiction', 'Poetry'];

const books = Array.from({length: 100}, (_, i) => ({
  id: `33333333-3333-3333-3333-${String(i+1).padStart(12, '0')}`,
  title: `Book Title ${i+1}`,
  description: `This is the description for book ${i+1}. It is an amazing read that will keep you on the edge of your seat.`,
  author_id: authors[i % 10].id,
  publisher_id: publishers[i % 5].id,
  genre: [genres[i % genres.length], genres[(i + 1) % genres.length]],
  release_year: 2000 + (i % 25),
  language: i % 3 === 0 ? 'English' : 'Telugu',
  pages: 100 + (i * 5),
  cover_image_url: images[i % images.length],
  buy_link: 'https://amazon.in',
  is_featured: i % 10 === 0
}));

let sql = `-- Insert 10 Authors
INSERT INTO public.authors (id, name, bio) VALUES
${authors.map(a => `  ('${a.id}', '${a.name}', '${a.bio}')`).join(',\n')}
ON CONFLICT (id) DO NOTHING;

-- Insert 5 Publishers
INSERT INTO public.publishers (id, name) VALUES
${publishers.map(p => `  ('${p.id}', '${p.name}')`).join(',\n')}
ON CONFLICT (id) DO NOTHING;

-- Insert 100 Books
INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES
${books.map(b => `  ('${b.id}', '${b.title}', '${b.description}', '${b.author_id}', '${b.publisher_id}', ARRAY['${b.genre.join("', '")}'], ${b.release_year}, '${b.language}', ${b.pages}, '${b.cover_image_url}', '${b.buy_link}', ${b.is_featured})`).join(',\n')}
ON CONFLICT (id) DO NOTHING;
`;

fs.writeFileSync('seed_100_books.sql', sql);
