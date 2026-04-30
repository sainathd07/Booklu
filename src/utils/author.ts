export function formatBookAuthors(book: any): string {
  if (!book) return "Unknown Author";

  let authors = [];
  if (book.book_authors && Array.isArray(book.book_authors) && book.book_authors.length > 0) {
    authors = book.book_authors.map((ba: any) => ba.authors).filter(Boolean);
  } else if (book.author) {
    // Fallback if not an array (e.g. from old author:authors(name))
    if (Array.isArray(book.author)) {
      authors = book.author;
    } else {
      authors = [book.author];
    }
  }

  if (authors.length > 0) {
    return authors.map((a: any) => a.name).join(", ");
  }
  
  return "Unknown Author";
}

export const authorSelectQuery =
  "author:authors!books_author_id_fkey(name), book_authors(authors!book_authors_author_id_fkey(name))";
