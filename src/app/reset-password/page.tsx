"use client";

import Link from "next/link";
import { useEffect, useMemo, useState } from "react";
import { useRouter, useSearchParams } from "next/navigation";
import { createClient } from "@/utils/supabase/client";

export default function ResetPasswordPage() {
  const supabase = useMemo(() => createClient(), []);
  const router = useRouter();
  const searchParams = useSearchParams();

  const [isReadyForPasswordReset, setIsReadyForPasswordReset] = useState(false);
  const [isPending, setIsPending] = useState(false);
  const [emailSent, setEmailSent] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState<string | null>(null);

  useEffect(() => {
    const checkSession = async () => {
      const { data } = await supabase.auth.getSession();
      if (data.session) {
        setIsReadyForPasswordReset(true);
      }
    };

    checkSession();
    const { data: listener } = supabase.auth.onAuthStateChange((_event, session) => {
      setIsReadyForPasswordReset(!!session);
    });

    return () => {
      listener.subscription.unsubscribe();
    };
  }, [supabase]);

  const mode = isReadyForPasswordReset ? "update" : "request";

  const handleSendResetLink = async (formData: FormData) => {
    setIsPending(true);
    setError(null);
    setSuccess(null);

    const email = (formData.get("email") as string)?.trim();
    if (!email) {
      setError("Please enter your email.");
      setIsPending(false);
      return;
    }

    const redirectTo = `${window.location.origin}/auth/callback?next=/reset-password`;
    const { error: resetError } = await supabase.auth.resetPasswordForEmail(email, { redirectTo });
    setIsPending(false);

    if (resetError) {
      setError(resetError.message);
      return;
    }

    setEmailSent(true);
    setSuccess("Reset link sent. Check your email and open the link to set a new password.");
  };

  const handleUpdatePassword = async (formData: FormData) => {
    setIsPending(true);
    setError(null);
    setSuccess(null);

    const password = (formData.get("password") as string) || "";
    const confirmPassword = (formData.get("confirmPassword") as string) || "";

    if (password.length < 6) {
      setError("Password must be at least 6 characters.");
      setIsPending(false);
      return;
    }
    if (password !== confirmPassword) {
      setError("Passwords do not match.");
      setIsPending(false);
      return;
    }

    const { error: updateError } = await supabase.auth.updateUser({ password });
    setIsPending(false);

    if (updateError) {
      setError(updateError.message);
      return;
    }

    const message = encodeURIComponent("Password updated successfully. Please log in with your new password.");
    router.push(`/login?message=${message}`);
  };

  return (
    <main className="flex-grow flex flex-col bg-background items-center justify-center py-12 px-4">
      <div className="w-full max-w-md flex flex-col items-center">
        <div className="font-lora text-xl md:text-2xl font-bold tracking-wider bg-brand text-white inline-block px-4 py-1.5 rounded-sm mb-6 shadow-sm">
          Booklu
        </div>

        <h1 className="font-lora text-3xl font-bold text-foreground mb-3">
          {mode === "request" ? "Reset Password" : "Set New Password"}
        </h1>
        <p className="text-sm text-muted text-center mb-8">
          {mode === "request"
            ? "Enter your email and we will send you a password reset link."
            : "Enter your new password below."}
        </p>

        {error && (
          <div className="w-full bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg mb-4 text-sm text-center">
            {error}
          </div>
        )}
        {success && (
          <div className="w-full bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded-lg mb-4 text-sm text-center">
            {success}
          </div>
        )}

        {mode === "request" ? (
          <form
            action={async (fd) => {
              await handleSendResetLink(fd);
            }}
            className="w-full space-y-4"
          >
            <input
              type="email"
              name="email"
              required
              placeholder="Email Address"
              className="w-full border border-gray-300 rounded-full px-6 py-3.5 focus:outline-none focus:border-brand focus:ring-1 focus:ring-brand text-foreground placeholder:text-muted shadow-sm bg-white"
            />
            <button
              type="submit"
              disabled={isPending}
              className="w-full bg-[#2B2B2B] text-white rounded-full py-3.5 font-bold hover:bg-black transition-colors shadow-sm disabled:opacity-50"
            >
              {isPending ? "Sending..." : "Send reset link"}
            </button>
            {emailSent ? (
              <p className="text-xs text-muted text-center">You can close this page after opening the reset email.</p>
            ) : null}
          </form>
        ) : (
          <form
            action={async (fd) => {
              await handleUpdatePassword(fd);
            }}
            className="w-full space-y-4"
          >
            <input
              type="password"
              name="password"
              required
              placeholder="New Password"
              className="w-full border border-gray-300 rounded-full px-6 py-3.5 focus:outline-none focus:border-brand focus:ring-1 focus:ring-brand text-foreground placeholder:text-muted shadow-sm bg-white"
            />
            <input
              type="password"
              name="confirmPassword"
              required
              placeholder="Confirm New Password"
              className="w-full border border-gray-300 rounded-full px-6 py-3.5 focus:outline-none focus:border-brand focus:ring-1 focus:ring-brand text-foreground placeholder:text-muted shadow-sm bg-white"
            />
            <button
              type="submit"
              disabled={isPending}
              className="w-full bg-[#2B2B2B] text-white rounded-full py-3.5 font-bold hover:bg-black transition-colors shadow-sm disabled:opacity-50"
            >
              {isPending ? "Updating..." : "Update password"}
            </button>
          </form>
        )}

        <p className="text-sm text-foreground mt-8">
          Back to <Link href="/login" className="font-bold hover:underline">Login</Link>
        </p>
      </div>
    </main>
  );
}
