import { ChevronLeft } from "lucide-react";
import Link from "next/link";
import AuthorForm from "../AuthorForm";

export default function NewAuthorPage() {
  return (
    <div>
      <Link href="/admin/authors" className="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-900 mb-6">
        <ChevronLeft className="w-4 h-4 mr-1" />
        Back to Authors
      </Link>
      <h1 className="text-2xl font-bold text-gray-900 mb-8">Add New Author</h1>
      <AuthorForm />
    </div>
  );
}
