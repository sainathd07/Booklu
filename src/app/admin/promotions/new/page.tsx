import { ChevronLeft } from "lucide-react";
import Link from "next/link";
import PromotionForm from "../PromotionForm";

export default function NewPromotionPage() {
  return (
    <div>
      <Link href="/admin/promotions" className="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-900 mb-6">
        <ChevronLeft className="w-4 h-4 mr-1" />
        Back to Promotions
      </Link>
      <h1 className="text-2xl font-bold text-gray-900 mb-8">Add Promotion</h1>
      <PromotionForm />
    </div>
  );
}
