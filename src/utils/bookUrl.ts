export function slugifyBookTitle(title: string) {
  return (title || "")
    .toLowerCase()
    .trim()
    .replace(/['"]/g, "")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 80) || "book";
}

export function getBookUrl(id: string, title: string) {
  return `/book/${id}/${slugifyBookTitle(title)}`;
}
