"use client";

export default function ShareWebsiteButton() {
  const onShare = async () => {
    const shareUrl = typeof window !== "undefined" ? window.location.origin : "https://booklu.in";
    const shareText = "Discover great Telugu books on Booklu.";

    if (typeof navigator !== "undefined" && navigator.share) {
      try {
        await navigator.share({
          title: "Booklu",
          text: shareText,
          url: shareUrl,
        });
      } catch {
        // User canceled share dialog; no action needed.
      }
      return;
    }

    if (typeof navigator !== "undefined" && navigator.clipboard?.writeText) {
      await navigator.clipboard.writeText(shareUrl);
      window.alert("Booklu link copied! You can now share it with your friends.");
      return;
    }

    window.prompt("Copy and share this link:", shareUrl);
  };

  return (
    <button type="button" onClick={onShare} className="hover:text-white">
      Tell a Friend
    </button>
  );
}
