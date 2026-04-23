import fs from 'fs';
import path from 'path';
import { createClient } from '@supabase/supabase-js';

const envPath = path.resolve(process.cwd(), 'booklu/.env.local');
const envStr = fs.readFileSync(envPath, 'utf8');
const envObj = {};

envStr.split('\n').forEach(line => {
  const match = line.match(/^([^=]+)=(.*)$/);
  if (match) {
    const key = match[1].trim();
    let val = match[2].trim();
    if (val.startsWith('"') && val.endsWith('"')) {
      val = val.slice(1, -1);
    }
    envObj[key] = val;
  }
});

const supabaseUrl = envObj['NEXT_PUBLIC_SUPABASE_URL'];
const supabaseKey = envObj['NEXT_PUBLIC_SUPABASE_ANON_KEY'];

const supabase = createClient(supabaseUrl, supabaseKey);

async function test() {
  const { data, error } = await supabase.from('books').select('*, author:authors(name)').eq('is_featured', true).limit(10);
  console.log("Error:", error);
  console.log("Featured books length:", data?.length);

  const { data: latest, error: lerr } = await supabase.from('books').select('*, author:authors(name)').eq('is_latest_arrival', true).order('created_at', { ascending: false }).limit(10);
  console.log("Latest error:", lerr);
  console.log("Latest length:", latest?.length);
}

test();
