"use server"

import { createClient } from "@/utils/supabase/server";
import { revalidatePath } from "next/cache";

export async function submitReviewAndStatus(
  bookId: string, 
  rating: number, 
  body: string, 
  status: string
) {
  const supabase = await createClient();
  const { data: { user } } = await supabase.auth.getUser();

  if (!user) {
    return { error: 'You must be logged in to leave a review.' }
  }

  if (status !== 'completed' && status !== 'dnf') {
    return { error: 'You can only rate a book if your bookshelf status is "Completed Reading" or "Did not Finish".' }
  }

  // Update or insert bookshelf status
  const { error: bookshelfError } = await supabase
    .from('bookshelves')
    .upsert({ user_id: user.id, book_id: bookId, status }, { onConflict: 'user_id, book_id' })

  if (bookshelfError) {
    return { error: 'Failed to update bookshelf status. Please try again.' }
  }

  // Upsert review
  if (rating > 0) {
    const { error: reviewError } = await supabase
      .from('reviews')
      .upsert({ user_id: user.id, book_id: bookId, rating, body }, { onConflict: 'user_id, book_id' })

    if (reviewError) {
      return { error: 'Failed to save review. Please try again.' }
    }
  }

  revalidatePath(`/book/${bookId}`);
  revalidatePath(`/book/${bookId}/reviews`);
  revalidatePath(`/profile`);
  
  return { success: true };
}