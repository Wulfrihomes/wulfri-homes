INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'estates',
  'estates',
  TRUE,
  10485760,
  ARRAY['image/jpeg', 'image/png', 'image/webp', 'image/gif']
)
ON CONFLICT (id) DO UPDATE
SET public = EXCLUDED.public,
    file_size_limit = EXCLUDED.file_size_limit,
    allowed_mime_types = EXCLUDED.allowed_mime_types;

GRANT SELECT ON public.property_estates, public.property_offerings,
  public.property_offering_options, public.property_estate_media TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.property_estates, public.property_offerings,
  public.property_offering_options, public.property_estate_media TO authenticated;

CREATE POLICY "Public can view active property estates"
  ON public.property_estates FOR SELECT
  TO anon, authenticated
  USING (
    status = 'active'
    OR public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can insert estates"
  ON public.property_estates FOR INSERT
  TO authenticated
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can update estates"
  ON public.property_estates FOR UPDATE
  TO authenticated
  USING (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  )
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Admins can delete estates"
  ON public.property_estates FOR DELETE
  TO authenticated
  USING (public.has_role(auth.uid(), 'admin'));

CREATE POLICY "Public can view active property offerings"
  ON public.property_offerings FOR SELECT
  TO anon, authenticated
  USING (
    (
      status = 'active'
      AND EXISTS (
        SELECT 1 FROM public.property_estates estate
        WHERE estate.id = estate_id AND estate.status = 'active'
      )
    )
    OR public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can insert offerings"
  ON public.property_offerings FOR INSERT
  TO authenticated
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can update offerings"
  ON public.property_offerings FOR UPDATE
  TO authenticated
  USING (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  )
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Admins can delete offerings"
  ON public.property_offerings FOR DELETE
  TO authenticated
  USING (public.has_role(auth.uid(), 'admin'));

CREATE POLICY "Public can view active offering options"
  ON public.property_offering_options FOR SELECT
  TO anon, authenticated
  USING (
    (
      EXISTS (
        SELECT 1
        FROM public.property_offerings offering
        JOIN public.property_estates estate ON estate.id = offering.estate_id
        WHERE offering.id = offering_id
          AND offering.status = 'active'
          AND estate.status = 'active'
      )
    )
    OR public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can insert offering options"
  ON public.property_offering_options FOR INSERT
  TO authenticated
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can update offering options"
  ON public.property_offering_options FOR UPDATE
  TO authenticated
  USING (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  )
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Admins can delete offering options"
  ON public.property_offering_options FOR DELETE
  TO authenticated
  USING (public.has_role(auth.uid(), 'admin'));

CREATE POLICY "Public can view published estate media"
  ON public.property_estate_media FOR SELECT
  TO anon, authenticated
  USING (
    (
      status = 'published'
      AND EXISTS (
        SELECT 1 FROM public.property_estates estate
        WHERE estate.id = estate_id AND estate.status = 'active'
      )
    )
    OR public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can insert estate media"
  ON public.property_estate_media FOR INSERT
  TO authenticated
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Property editors can update estate media"
  ON public.property_estate_media FOR UPDATE
  TO authenticated
  USING (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  )
  WITH CHECK (
    public.has_role(auth.uid(), 'admin')
    OR public.has_role(auth.uid(), 'moderator')
  );

CREATE POLICY "Admins can delete estate media"
  ON public.property_estate_media FOR DELETE
  TO authenticated
  USING (public.has_role(auth.uid(), 'admin'));

CREATE POLICY "Public can view estate storage"
  ON storage.objects FOR SELECT
  TO anon, authenticated
  USING (bucket_id = 'estates');

CREATE POLICY "Property editors can upload estate media"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (
    bucket_id = 'estates'
    AND (
      public.has_role(auth.uid(), 'admin')
      OR public.has_role(auth.uid(), 'moderator')
    )
  );

CREATE POLICY "Property editors can update estate media files"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (
    bucket_id = 'estates'
    AND (
      public.has_role(auth.uid(), 'admin')
      OR public.has_role(auth.uid(), 'moderator')
    )
  )
  WITH CHECK (
    bucket_id = 'estates'
    AND (
      public.has_role(auth.uid(), 'admin')
      OR public.has_role(auth.uid(), 'moderator')
    )
  );

CREATE POLICY "Property editors can remove estate media files"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (
    bucket_id = 'estates'
    AND (
      public.has_role(auth.uid(), 'admin')
      OR public.has_role(auth.uid(), 'moderator')
    )
  );
