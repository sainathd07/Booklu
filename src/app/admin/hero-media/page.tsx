import { createClient } from "@/utils/supabase/server";
import HeroMediaForm from "./HeroMediaForm";

export default async function HeroMediaPage() {
  const supabase = await createClient();
  const { data } = await supabase
    .from("site_media_settings")
    .select("image_url")
    .eq("setting_key", "home_hero_image")
    .maybeSingle();

  return (
    <div>
      <h1 className="text-2xl font-bold text-gray-900 mb-2">Home Hero Media</h1>
      <p className="text-sm text-gray-500 mb-8">
        Upload or set the image shown in the homepage hero mockup (right side).
      </p>
      <HeroMediaForm initialImageUrl={data?.image_url || null} />
    </div>
  );
}
