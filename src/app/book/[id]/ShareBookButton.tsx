"use client";

import { Share2 } from "lucide-react";
import { useState } from "react";

export default function ShareBookButton({
  title,
  authorName,
}: {
  title: string;
  authorName: string;
}) {
  const [copied, setCopied] = useState(false);

  const handleShare = async () => {
    const shareTitle = `${title} by ${authorName}`;
    const shareText = `Check out "${title}" by ${authorName} on Booklu.`;
    const shareUrl = window.location.href;

    try {
      if (navigator.share) {
        await navigator.share({ title: shareTitle, text: shareText, url: shareUrl });
        return;
      }
    } catch {
      // Ignore share cancel errors and fallback to copy.
    }

    try {
      await navigator.clipboard.writeText(shareUrl);
      setCopied(true);
      setTimeout(() => setCopied(false), 1800);
    } catch {
      // If clipboard fails, do nothing.
    }
  };

  return (
    <button
      type="button"
      onClick={handleShare}
      className="inline-flex items-center gap-2 rounded-full border border-[#8A3B43]/30 bg-white px-3.5 py-2 text-xs font-semibold text-[#8A3B43] shadow-sm transition-colors hover:bg-[#8A3B43]/5"
      aria-label="Share this book"
      title="Share this book"
    >
      <Share2 className="h-4 w-4" />
      {copied ? "Link copied" : "Share this book"}
    </button>
  );
}
