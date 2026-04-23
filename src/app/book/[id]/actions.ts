"use server"

import { createClient } from "@/utils/supabase/server";
import { revalidatePath } from "next/cache";

export async function updateBookshelfStatus(bookId: string, status: string) {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();

  if (!user) {
    return { error: "You must be logged in to add a book to your bookshelf." };
  }

  const { error } = await supabase
    .from('bookshelves')
    .upsert({ user_id: user.id, book_id: bookId, status }, { onConflict: 'user_id, book_id' });

  if (error) {
    return { error: "Failed to update bookshelf. Please try again." };
  }

  revalidatePath(`/book/${bookId}`);
  revalidatePath('/profile');
  return { success: true };
}