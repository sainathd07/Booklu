"use client";

import { useState, useRef, useEffect } from "react";

export default function BuyNowDropdown({ buyLinks }: { buyLinks: { url: string, label: string }[] }) {
  const [isOpen, setIsOpen] = useState(false);
  const dropdownRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target as Node)) {
        setIsOpen(false);
      }
    };
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  if (!buyLinks || buyLinks.length === 0) return null;

  return (
    <div className="relative" ref={dropdownRef}>
      <button 
        onClick={() => setIsOpen(!isOpen)}
        className={`w-full bg-[#8A3B43] text-white font-semibold py-3.5 hover:bg-[#8A3B43]/90 transition-colors text-sm flex items-center justify-between px-5 group ${isOpen ? '' : 'rounded-b-xl'}`}
      >
        <span className="tracking-wide">Buy now</span>
        <span className={`text-white text-sm font-light pl-4 flex items-center justify-center border-l border-white/20 leading-none pb-0.5 transition-transform ${isOpen ? 'rotate-180' : ''}`}>▼</span>
      </button>
      
      {isOpen && (
        <div className="absolute left-0 top-full w-full bg-white border border-[#8A3B43]/20 rounded-b-xl shadow-xl transition-all duration-200 z-20 flex flex-col overflow-hidden">
          {buyLinks.map((link, i) => (
            <a 
              key={i}
              href={link.url} 
              target="_blank" 
              rel="noopener noreferrer"
              className="text-left px-5 py-3 text-xs md:text-sm font-medium text-foreground hover:bg-gray-50 hover:text-[#8A3B43] border-b border-gray-100 last:border-b-0 transition-colors"
            >
              {link.label || 'Buy now'}
            </a>
          ))}
        </div>
      )}
    </div>
  );
}