BEGIN;

CREATE TABLE IF NOT EXISTS public.property_estates (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  catalogue_key TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  location TEXT,
  city TEXT,
  state TEXT,
  country TEXT,
  country_code TEXT,
  lga TEXT,
  locality TEXT,
  development_corridor TEXT,
  tagline TEXT,
  description TEXT,
  detail_content JSONB,
  phase TEXT,
  status TEXT NOT NULL DEFAULT 'active'
    CHECK (status IN ('active', 'inactive', 'archived')),
  title_documentation JSONB,
  developer TEXT,
  featured BOOLEAN NOT NULL DEFAULT FALSE,
  map_embed_url TEXT,
  map_url TEXT,
  youtube_video_id TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT property_estates_title_documentation_array
    CHECK (title_documentation IS NULL OR JSONB_TYPEOF(title_documentation) = 'array'),
  CONSTRAINT property_estates_detail_content_object
    CHECK (detail_content IS NULL OR JSONB_TYPEOF(detail_content) = 'object')
);

CREATE TABLE IF NOT EXISTS public.property_offerings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estate_id UUID NOT NULL
    REFERENCES public.property_estates(id) ON DELETE RESTRICT,
  source_system TEXT NOT NULL DEFAULT 'wulfri-discover',
  source_key TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  category TEXT
    CHECK (category IS NULL OR category IN ('land', 'housing', 'commercial')),
  subcategory TEXT,
  description TEXT,
  status TEXT NOT NULL DEFAULT 'active'
    CHECK (status IN ('active', 'inactive', 'archived')),
  availability_status TEXT
    CHECK (availability_status IS NULL OR availability_status IN
      ('available', 'reserved', 'sold', 'sold_out', 'unavailable', 'coming_soon')),
  development_status TEXT
    CHECK (development_status IS NULL OR development_status IN
      ('off_plan', 'under_construction_shell', 'completed_finished')),
  features TEXT[],
  price_from_display TEXT,
  price_from_amount NUMERIC(18, 2)
    CHECK (price_from_amount IS NULL OR price_from_amount >= 0),
  currency_code TEXT NOT NULL DEFAULT 'NGN'
    CHECK (currency_code ~ '^[A-Z]{3}$'),
  detail_content JSONB,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT property_offerings_source_identity_unique UNIQUE (source_system, source_key),
  CONSTRAINT property_offerings_detail_content_object
    CHECK (detail_content IS NULL OR JSONB_TYPEOF(detail_content) = 'object')
);

CREATE TABLE IF NOT EXISTS public.property_offering_options (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  offering_id UUID NOT NULL
    REFERENCES public.property_offerings(id) ON DELETE RESTRICT,
  source_option_key TEXT NOT NULL,
  label TEXT NOT NULL,
  unit_type TEXT,
  size_value NUMERIC(12, 2)
    CHECK (size_value IS NULL OR size_value > 0),
  size_unit TEXT,
  size_display TEXT,
  bedrooms INTEGER CHECK (bedrooms IS NULL OR bedrooms >= 0),
  has_bq BOOLEAN,
  availability_status TEXT
    CHECK (availability_status IS NULL OR availability_status IN
      ('available', 'reserved', 'sold', 'sold_out', 'unavailable', 'coming_soon')),
  development_status TEXT
    CHECK (development_status IS NULL OR development_status IN
      ('off_plan', 'under_construction_shell', 'completed_finished')),
  price_display TEXT,
  price_amount NUMERIC(18, 2)
    CHECK (price_amount IS NULL OR price_amount >= 0),
  currency_code TEXT
    CHECK (currency_code IS NULL OR currency_code ~ '^[A-Z]{3}$'),
  payment_plans JSONB,
  features TEXT[],
  detail_content JSONB,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT property_offering_options_source_key_unique
    UNIQUE (offering_id, source_option_key),
  CONSTRAINT property_offering_options_payment_plans_array
    CHECK (payment_plans IS NULL OR JSONB_TYPEOF(payment_plans) = 'array'),
  CONSTRAINT property_offering_options_detail_content_object
    CHECK (detail_content IS NULL OR JSONB_TYPEOF(detail_content) = 'object')
);

CREATE TABLE IF NOT EXISTS public.property_estate_media (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  estate_id UUID NOT NULL
    REFERENCES public.property_estates(id) ON DELETE RESTRICT,
  source_media_key TEXT NOT NULL,
  media_type TEXT NOT NULL
    CHECK (media_type IN ('photo', 'render', 'floor_plan', 'video', 'virtual_tour', 'document_preview')),
  title TEXT NOT NULL,
  description TEXT,
  url TEXT NOT NULL,
  metadata JSONB,
  display_order INTEGER,
  status TEXT NOT NULL DEFAULT 'published'
    CHECK (status IN ('draft', 'published', 'archived')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT property_estate_media_source_key_unique
    UNIQUE (estate_id, source_media_key),
  CONSTRAINT property_estate_media_metadata_object
    CHECK (metadata IS NULL OR JSONB_TYPEOF(metadata) = 'object')
);

CREATE INDEX IF NOT EXISTS property_offerings_estate_category_status_idx
  ON public.property_offerings (estate_id, category, status);
CREATE INDEX IF NOT EXISTS property_offerings_availability_idx
  ON public.property_offerings (availability_status, development_status);
CREATE INDEX IF NOT EXISTS property_offering_options_offering_idx
  ON public.property_offering_options (offering_id, availability_status, development_status);
CREATE INDEX IF NOT EXISTS property_estate_media_order_idx
  ON public.property_estate_media (estate_id, display_order);

ALTER TABLE public.property_estates ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.property_offerings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.property_offering_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.property_estate_media ENABLE ROW LEVEL SECURITY;

COMMIT;
