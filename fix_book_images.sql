-- Run this script in your Supabase SQL Editor to fix the broken book images
-- It updates the cover_image_url for all books to use working, high-quality images from Unsplash.

UPDATE public.books
SET cover_image_url = (
  ARRAY[
    'https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1524578948126-787e914eeebf?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1495640388908-05fa85288e61?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1476275466078-4007374efac4?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1614113489855-66422ad300a4?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1511108690759-009324a90311?q=80&w=800&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?q=80&w=800&auto=format&fit=crop'
  ]
)[(strpos('0123456789abcdef', substr(id::text, 36, 1)) % 10) + 1];
