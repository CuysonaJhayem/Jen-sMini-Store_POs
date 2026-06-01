import { createClient } from '@supabase/supabase-js';

const SUPABASE_URL = 'https://ynlxajohmxrizleerqgb.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_r6QXATdlVHF8VNrt93-upA_qDUnlfWk';

export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
