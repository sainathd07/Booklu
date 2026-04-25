"use client";

import { useState } from "react";
import { submitReviewAndStatus } from "./actions";
import { useRouter } from "next/navigation";

export default function RateForm({ bookId, initialStatus, initialRating = 0, initialReview = "" }: { bookId: string, initialStatus: string, initialRating?: number, initialReview?: string }) {
  const [rating, setRating] = useState(initialRating);
  const [hoverRating, setHoverRating] = useState(0);
  const [status, setStatus] = useState(initialStatus || 'planning');
  const [review, setReview] = useState(initialReview);
  const [isPending, setIsPending] = useState(false);
  const [error, setError] = useState<string | null>(null);
  
  const router = useRouter();

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setIsPending(true);
    setError(null);

    if (status !== 'completed' && status !== 'dnf') {
      setError("Bookshelf status must be 'Completed Reading' or 'Did not Finish' in order to leave a rating.");
      setIsPending(false);
      return;
    }

    if (rating === 0) {
      setError("Please select a star rating.");
      setIsPending(false);
      return;
    }

    const result = await submitReviewAndStatus(bookId, rating, review, status);

    if (result.error) {
      setError(result.error);
      setIsPending(false);
    } else {
      router.push(`/book/${bookId}`);
    }
  };

  return (
    <form onSubmit={handleSubmit} className="space-y-6">
      {error && (
        <div className="bg-red-50 border border-red-200 text-red-600 px-4 py-3 rounded-lg text-sm mb-6">
          {error}
        </div>
      )}

      <div>
        <label className="text-sm font-bold text-foreground block mb-2">Bookshelf Status</label>
        <select 
          value={status}
          onChange={(e) => setStatus(e.target.value)}
          disabled={initialRating > 0}
          className="w-full border border-gray-300 rounded-lg p-3 text-sm focus:outline-none focus:ring-1 focus:ring-[#8A3B43] focus:border-[#8A3B43] bg-white cursor-pointer"
        >
          <option value="planning">To Read</option>
          <option value="reading">Currently Reading</option>
          <option value="completed">Completed Reading</option>
          <option value="dnf">Did not Finish</option>
        </select>
        <p className="text-[10px] text-muted mt-1.5 ml-1">
          {initialRating > 0
            ? "Bookshelf status is locked after the first review submission."
            : "You must select \"Completed Reading\" or \"Did not Finish\" to leave a review."}
        </p>
      </div>

      <div>
        <label className="text-sm font-bold text-foreground block mb-2">Your Rating</label>
        <div className="flex gap-2">
          {[1, 2, 3, 4, 5].map((star) => (
            <button 
              key={star} 
              type="button" 
              onClick={() => setRating(star)}
              onMouseEnter={() => setHoverRating(star)}
              onMouseLeave={() => setHoverRating(0)}
              className={`${(hoverRating || rating) >= star ? 'text-[#EAB308]' : 'text-gray-300'} hover:text-[#EAB308] transition-colors`}
            >
              <svg className="w-8 h-8 fill-current" viewBox="0 0 20 20">
                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
              </svg>
            </button>
          ))}
        </div>
      </div>

      <div>
        <label className="text-sm font-bold text-foreground block mb-2">Your Review (Optional)</label>
        <textarea 
          rows={6}
          value={review}
          onChange={(e) => setReview(e.target.value)}
          placeholder="What did you think about this book?"
          className="w-full border border-gray-300 rounded-lg p-3 text-sm focus:outline-none focus:ring-1 focus:ring-[#8A3B43] focus:border-[#8A3B43] resize-none"
        ></textarea>
      </div>

      <button 
        type="submit" 
        disabled={isPending}
        className="bg-[#8A3B43] text-white px-6 py-2.5 rounded-lg text-sm font-bold shadow-sm hover:bg-[#8A3B43]/90 transition-colors w-full sm:w-auto disabled:opacity-50"
      >
        {isPending ? 'Submitting...' : (initialRating > 0 ? 'Update Review' : 'Submit Review')}
      </button>
    </form>
  );
}