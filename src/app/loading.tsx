export default function Loading() {
  return (
    <div className="flex-1 flex items-center justify-center min-h-[50vh]">
      <div className="flex flex-col items-center gap-4 text-muted">
        <div className="w-10 h-10 border-4 border-[#8A3B43]/20 border-t-[#8A3B43] rounded-full animate-spin"></div>
        <p className="font-medium animate-pulse text-sm">Loading...</p>
      </div>
    </div>
  );
}
