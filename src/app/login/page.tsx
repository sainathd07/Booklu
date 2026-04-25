"use client";

import Link from "next/link";
import { useState, Suspense } from "react";
import { login } from "@/app/auth/actions";
import { createClient } from "@/utils/supabase/client";
import { useSearchParams } from "next/navigation";

function LoginForm() {
  const [showPassword, setShowPassword] = useState(false);
  const [isPending, setIsPending] = useState(false);
  const searchParams = useSearchParams();
  const errorMessage = searchParams.get('error');
  const infoMessage = searchParams.get('message');

  const handleGoogleLogin = async () => {
    const supabase = createClient();
    await supabase.auth.signInWithOAuth({
      provider: 'google',
      options: {
        redirectTo: `${window.location.origin}/auth/callback`,
      },
    });
  };

  return (
    <div className="w-full max-w-md flex flex-col items-center">
      
      <div className="font-lora text-xl md:text-2xl font-bold tracking-wider bg-brand text-white inline-block px-4 py-1.5 rounded-sm mb-6 shadow-sm">
        Booklu
      </div>
      
      <h1 className="font-lora text-3xl font-bold text-foreground mb-8">Please log in</h1>

      {errorMessage && (
        <div className="w-full bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg mb-6 text-sm text-center">
          {errorMessage}
        </div>
      )}
      {infoMessage && (
        <div className="w-full bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded-lg mb-6 text-sm text-center">
          {infoMessage}
        </div>
      )}

      <form action={login} onSubmit={() => setIsPending(true)} className="w-full space-y-4">
        <div className="w-full">
          <input 
            type="email" 
            name="email"
            required
            placeholder="Email Address"
            className="w-full border border-gray-300 rounded-full px-6 py-3.5 focus:outline-none focus:border-brand focus:ring-1 focus:ring-brand text-foreground placeholder:text-muted shadow-sm bg-white"
          />
        </div>
        
        <div className="w-full relative">
          <input 
            type={showPassword ? "text" : "password"} 
            name="password"
            required
            placeholder="Password"
            className="w-full border border-gray-300 rounded-full px-6 py-3.5 pr-20 focus:outline-none focus:border-brand focus:ring-1 focus:ring-brand text-foreground placeholder:text-muted shadow-sm bg-white"
          />
          <button 
            type="button" 
            onClick={() => setShowPassword(!showPassword)}
            className="absolute right-6 top-1/2 -translate-y-1/2 text-sm text-muted hover:text-foreground font-medium"
          >
            {showPassword ? "Hide" : "Show"}
          </button>
        </div>

        <button 
          type="submit" 
          disabled={isPending}
          className="w-full bg-[#2B2B2B] text-white rounded-full py-3.5 font-bold hover:bg-black transition-colors shadow-sm mt-2 disabled:opacity-50"
        >
          {isPending ? "Logging in..." : "Login with email"}
        </button>
      </form>

      <p className="mt-6 mb-8 text-sm text-foreground">
        Forgot Password? <Link href="/reset-password" className="font-bold hover:underline">Reset it</Link>
      </p>

      <button onClick={handleGoogleLogin} type="button" className="w-full border-2 border-[#2B2B2B] rounded-full py-3 flex items-center justify-center gap-3 hover:bg-gray-50 transition-colors mb-8 shadow-sm bg-white">
        <svg viewBox="0 0 24 24" className="w-5 h-5" xmlns="http://www.w3.org/2000/svg">
          <path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/>
          <path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/>
          <path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z" fill="#FBBC05"/>
          <path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335"/>
        </svg>
        <span className="font-bold text-foreground">Continue with Google</span>
      </button>

      <p className="text-sm text-foreground">
        Don't have an account? <Link href="/signup" className="font-bold hover:underline">Sign up</Link>
      </p>

    </div>
  );
}

export default function LoginPage() {
  return (
    <main className="flex-grow flex flex-col bg-background items-center justify-center py-12 px-4">
      <Suspense fallback={<div className="w-full max-w-md text-center py-12">Loading...</div>}>
        <LoginForm />
      </Suspense>
    </main>
  );
}