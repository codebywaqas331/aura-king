CREATE TABLE IF NOT EXISTS public.app_config (
  id integer PRIMARY KEY DEFAULT 1,
  data jsonb NOT NULL DEFAULT '{}'::jsonb,
  CONSTRAINT app_config_single_row CHECK (id = 1)
);

CREATE TABLE IF NOT EXISTS public.licenses (
  id text PRIMARY KEY,
  license_key text NOT NULL UNIQUE,
  full_name text NOT NULL DEFAULT '',
  phone text NOT NULL DEFAULT '',
  email text NOT NULL DEFAULT '',
  amount text NOT NULL DEFAULT '',
  status text NOT NULL DEFAULT 'pending',
  duration_label text NOT NULL DEFAULT '1 Month',
  expires_at timestamptz,
  lifetime boolean NOT NULL DEFAULT false,
  max_devices integer NOT NULL DEFAULT 1,
  license_devices jsonb NOT NULL DEFAULT '[]'::jsonb,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT licenses_valid_status CHECK (status IN ('pending', 'approved', 'blocked')),
  CONSTRAINT licenses_positive_device_limit CHECK (max_devices >= 1)
);

CREATE TABLE IF NOT EXISTS public.signals (
  id text PRIMARY KEY,
  pair text NOT NULL,
  market text,
  timer text,
  mode text,
  direction text NOT NULL,
  entry text,
  expiry text,
  accuracy text,
  strength text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS licenses_status_idx ON public.licenses (status);
CREATE INDEX IF NOT EXISTS licenses_expires_at_idx ON public.licenses (expires_at);
CREATE INDEX IF NOT EXISTS licenses_created_at_idx ON public.licenses (created_at DESC);
CREATE INDEX IF NOT EXISTS signals_created_at_idx ON public.signals (created_at DESC);
CREATE INDEX IF NOT EXISTS signals_pair_idx ON public.signals (pair);

CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS licenses_set_updated_at ON public.licenses;
CREATE TRIGGER licenses_set_updated_at
BEFORE UPDATE ON public.licenses
FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

ALTER TABLE public.app_config ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.licenses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.signals ENABLE ROW LEVEL SECURITY;

GRANT ALL ON TABLE public.app_config TO service_role;
GRANT ALL ON TABLE public.licenses TO service_role;
GRANT ALL ON TABLE public.signals TO service_role;

INSERT INTO public.app_config (id, data)
VALUES (1, '{
  "apiKey": "",
  "recoveryEmail": "",
  "supabaseUrl": "",
  "supabaseAnonKey": "",
  "authMode": "local",
  "allowMasterApiKeyBypass": false,
  "whatsappUrl": "",
  "telegramUrl": "",
  "phone": "",
  "developer": ""
}'::jsonb)
ON CONFLICT (id) DO NOTHING;