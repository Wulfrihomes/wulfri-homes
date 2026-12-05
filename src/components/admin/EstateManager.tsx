import { ChangeEvent, FormEvent, useEffect, useState } from "react";
import { ImagePlus, Loader2, Pencil, Plus, Save, Upload, X } from "lucide-react";
import { toast } from "sonner";
import { supabase } from "@/integrations/supabase/client";
import type { Json, Tables, TablesInsert, TablesUpdate } from "@/integrations/supabase/types";

type Estate = Tables<"property_estates">;
type EstateMedia = Tables<"property_estate_media">;
type Offering = Tables<"property_offerings">;
type OfferingOption = Tables<"property_offering_options">;

interface EstateForm {
  catalogue_key: string;
  slug: string;
  name: string;
  location: string;
  state: string;
  developer: string;
  youtube_video_id: string;
  status: string;
}

const emptyForm: EstateForm = {
  catalogue_key: "",
  slug: "",
  name: "",
  location: "",
  state: "",
  developer: "",
  youtube_video_id: "",
  status: "active",
};

function getVideoId(value: string): string | null {
  const trimmed = value.trim();
  if (!trimmed) return null;
  if (/^[\w-]{11}$/.test(trimmed)) return trimmed;

  try {
    const url = new URL(trimmed);
    const videoId =
      url.searchParams.get("v") ??
      (url.hostname.endsWith("youtu.be")
        ? url.pathname.slice(1)
        : url.pathname.match(/\/(?:embed|shorts)\/([\w-]{11})/)?.[1]);
    return videoId && /^[\w-]{11}$/.test(videoId) ? videoId : null;
  } catch {
    return null;
  }
}

function slugify(value: string): string {
  return value
    .toLowerCase()
    .trim()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "");
}

function asMetadata(value: Json | null): { [key: string]: Json | undefined } {
  return value !== null && typeof value === "object" && !Array.isArray(value) ? value : {};
}

export default function EstateManager() {
  const [estates, setEstates] = useState<Estate[]>([]);
  const [media, setMedia] = useState<EstateMedia[]>([]);
  const [offerings, setOfferings] = useState<Offering[]>([]);
  const [options, setOptions] = useState<OfferingOption[]>([]);
  const [selectedEstate, setSelectedEstate] = useState<Estate | null>(null);
  const [form, setForm] = useState<EstateForm>(emptyForm);
  const [slugEdited, setSlugEdited] = useState(false);
  const [addingTierFor, setAddingTierFor] = useState<string | null>(null);
  const [tierDraft, setTierDraft] = useState({ label: "", price_display: "", price_amount: "" });
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [uploading, setUploading] = useState(false);

  const loadEstates = async () => {
    setLoading(true);
    const { data, error } = await supabase
      .from("property_estates")
      .select("*")
      .order("name", { ascending: true });

    if (error) toast.error(`Could not load estates: ${error.message}`);
    else setEstates(data ?? []);
    setLoading(false);
  };

  useEffect(() => {
    void loadEstates();
  }, []);

  useEffect(() => {
    const loadMedia = async () => {
      if (!selectedEstate) {
        setMedia([]);
        setOfferings([]);
        setOptions([]);
        return;
      }

      const [mediaResult, offeringResult] = await Promise.all([
        supabase
          .from("property_estate_media")
          .select("*")
          .eq("estate_id", selectedEstate.id)
          .order("display_order", { ascending: true }),
        supabase
          .from("property_offerings")
          .select("*")
          .eq("estate_id", selectedEstate.id)
          .order("name", { ascending: true }),
      ]);

      if (mediaResult.error) toast.error(`Could not load estate media: ${mediaResult.error.message}`);
      else setMedia(mediaResult.data ?? []);

      if (offeringResult.error) {
        toast.error(`Could not load estate pricing: ${offeringResult.error.message}`);
        setOfferings([]);
        setOptions([]);
        return;
      }

      const loadedOfferings = offeringResult.data ?? [];
      setOfferings(loadedOfferings);
      if (loadedOfferings.length === 0) {
        setOptions([]);
        return;
      }

      const { data: optionData, error: optionError } = await supabase
        .from("property_offering_options")
        .select("*")
        .in("offering_id", loadedOfferings.map((offering) => offering.id))
        .order("created_at", { ascending: true });
      if (optionError) toast.error(`Could not load price tiers: ${optionError.message}`);
      else setOptions(optionData ?? []);
    };

    void loadMedia();
  }, [selectedEstate]);

  const startNewEstate = () => {
    setSelectedEstate(null);
    setSlugEdited(false);
    setMedia([]);
    setOfferings([]);
    setOptions([]);
    setAddingTierFor(null);
    setTierDraft({ label: "", price_display: "", price_amount: "" });
    setForm(emptyForm);
  };

  const editEstate = (estate: Estate) => {
    setSelectedEstate(estate);
    setSlugEdited(true);
    setAddingTierFor(null);
    setTierDraft({ label: "", price_display: "", price_amount: "" });
    setForm({
      catalogue_key: estate.catalogue_key,
      slug: estate.slug,
      name: estate.name,
      location: estate.location ?? "",
      state: estate.state ?? "",
      developer: estate.developer ?? "",
      youtube_video_id: estate.youtube_video_id ?? "",
      status: estate.status,
    });
  };

  const saveEstate = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    const slug = slugify(form.slug);
    const videoId = getVideoId(form.youtube_video_id);

    if (!form.name.trim() || !slug) {
      toast.error("Enter an estate name and a valid slug.");
      return;
    }
    if (form.youtube_video_id.trim() && !videoId) {
      toast.error("Enter a valid YouTube URL or 11-character video ID.");
      return;
    }

    const fields = {
      catalogue_key: form.catalogue_key || slug,
      slug,
      name: form.name.trim(),
      location: form.location.trim() || null,
      state: form.state.trim() || null,
      developer: form.developer.trim() || null,
      youtube_video_id: videoId,
      status: form.status,
    };

    setSaving(true);
    const result = selectedEstate
      ? await supabase
          .from("property_estates")
          .update(fields satisfies TablesUpdate<"property_estates">)
          .eq("id", selectedEstate.id)
          .select()
          .single()
      : await supabase
          .from("property_estates")
          .insert(fields satisfies TablesInsert<"property_estates">)
          .select()
          .single();
    setSaving(false);

    if (result.error) {
      toast.error(`Could not save estate: ${result.error.message}`);
      return;
    }

    setSelectedEstate(result.data);
    setForm({
      ...fields,
      location: fields.location ?? "",
      state: fields.state ?? "",
      developer: fields.developer ?? "",
      youtube_video_id: fields.youtube_video_id ?? "",
    });
    setEstates((current) => {
      const updated = current.filter((estate) => estate.id !== result.data.id);
      return [...updated, result.data].sort((a, b) => a.name.localeCompare(b.name));
    });
    toast.success("Estate saved.");
  };

  const uploadImages = async (event: ChangeEvent<HTMLInputElement>) => {
    const files = Array.from(event.target.files ?? []);
    event.target.value = "";
    if (!selectedEstate || files.length === 0) return;

    setUploading(true);
    for (const file of files) {
      if (file.size > 10 * 1024 * 1024) {
        toast.error(`${file.name} exceeds the 10 MB limit.`);
        continue;
      }

      const safeName = file.name.replace(/[^a-zA-Z0-9._-]/g, "-");
      const path = `${selectedEstate.id}/${crypto.randomUUID()}-${safeName}`;
      const { error: uploadError } = await supabase.storage.from("estates").upload(path, file, {
        contentType: file.type,
        upsert: false,
      });

      if (uploadError) {
        toast.error(`Could not upload ${file.name}: ${uploadError.message}`);
        continue;
      }

      const publicUrl = supabase.storage.from("estates").getPublicUrl(path).data.publicUrl;
      const nextOrder = media.reduce((highest, item) => Math.max(highest, item.display_order ?? -1), -1) + 1;
      const { data, error: insertError } = await supabase
        .from("property_estate_media")
        .insert({
          estate_id: selectedEstate.id,
          source_media_key: `cms:${crypto.randomUUID()}`,
          media_type: "photo",
          title: file.name,
          url: publicUrl,
          display_order: nextOrder,
          status: "published",
          metadata: { storage_path: path, is_hero: false },
        })
        .select()
        .single();

      if (insertError) {
        const { error: cleanupError } = await supabase.storage.from("estates").remove([path]);
        toast.error(
          cleanupError
            ? `Could not save ${file.name} to the catalogue (${insertError.message}); uploaded file cleanup failed (${cleanupError.message}).`
            : `Could not save ${file.name} to the catalogue: ${insertError.message}`,
        );
        continue;
      }

      setMedia((current) => [...current, data]);
      toast.success(`${file.name} uploaded.`);
    }
    setUploading(false);
  };

  const setHeroImage = async (item: EstateMedia) => {
    const updates = media.map(async (current) => {
      const metadata = { ...asMetadata(current.metadata), is_hero: current.id === item.id };
      return supabase
        .from("property_estate_media")
        .update({ metadata })
        .eq("id", current.id)
        .select()
        .single();
    });

    const results = await Promise.all(updates);
    const failed = results.find((result) => result.error);
    if (failed?.error) {
      toast.error(`Could not update hero image: ${failed.error.message}`);
      return;
    }

    setMedia(results.flatMap((result) => (result.data ? [result.data] : [])));
    toast.success("Hero image updated.");
  };

  const saveOfferingPrice = async (offering: Offering) => {
    if (offering.price_from_amount !== null && (!Number.isFinite(offering.price_from_amount) || offering.price_from_amount < 0)) {
      toast.error("Enter a valid non-negative starting price.");
      return;
    }

    const { error } = await supabase
      .from("property_offerings")
      .update({
        price_from_display: offering.price_from_display,
        price_from_amount: offering.price_from_amount,
      })
      .eq("id", offering.id);
    if (error) toast.error(`Could not save starting price: ${error.message}`);
    else toast.success("Starting price saved.");
  };

  const saveOptionPrice = async (option: OfferingOption) => {
    if (option.price_amount !== null && (!Number.isFinite(option.price_amount) || option.price_amount < 0)) {
      toast.error("Enter a valid non-negative tier price.");
      return;
    }

    const { error } = await supabase
      .from("property_offering_options")
      .update({
        price_display: option.price_display,
        price_amount: option.price_amount,
      })
      .eq("id", option.id);
    if (error) toast.error(`Could not save price tier: ${error.message}`);
    else toast.success("Price tier saved.");
  };

  const addPriceTier = async (event: FormEvent<HTMLFormElement>, offeringId: string) => {
    event.preventDefault();
    const amount = tierDraft.price_amount.trim() ? Number(tierDraft.price_amount) : null;
    if (amount !== null && (!Number.isFinite(amount) || amount < 0)) {
      toast.error("Enter a valid non-negative tier price.");
      return;
    }

    const { data, error } = await supabase
      .from("property_offering_options")
      .insert({
        offering_id: offeringId,
        source_option_key: `cms:${crypto.randomUUID()}`,
        label: tierDraft.label.trim(),
        price_display: tierDraft.price_display.trim() || null,
        price_amount: amount,
      })
      .select()
      .single();

    if (error) {
      toast.error(`Could not add price tier: ${error.message}`);
      return;
    }

    setOptions((current) => [...current, data]);
    setTierDraft({ label: "", price_display: "", price_amount: "" });
    setAddingTierFor(null);
    toast.success("Price tier added.");
  };

  return (
    <section className="grid gap-6 lg:grid-cols-[minmax(0,1fr)_minmax(0,1.4fr)]">
      <div className="bg-ivory border border-border">
        <div className="flex items-center justify-between border-b border-border p-4">
          <div>
            <h2 className="font-serif text-xl text-charcoal">Estate inventory</h2>
            <p className="mt-1 text-xs text-stone">Manage listing details, video links, and photos.</p>
          </div>
          <button onClick={startNewEstate} className="inline-flex items-center gap-2 bg-primary px-3 py-2 text-xs uppercase tracking-wider text-ivory">
            <Plus className="h-4 w-4" /> Add estate
          </button>
        </div>
        {loading ? (
          <div className="flex justify-center p-12"><Loader2 className="h-6 w-6 animate-spin text-primary" /></div>
        ) : estates.length === 0 ? (
          <p className="p-6 text-sm text-stone">No estates found in the catalogue database.</p>
        ) : (
          <ul className="divide-y divide-border">
            {estates.map((estate) => (
              <li key={estate.id}>
                <button
                  onClick={() => editEstate(estate)}
                  className={`flex w-full items-center justify-between gap-3 p-4 text-left hover:bg-linen ${selectedEstate?.id === estate.id ? "bg-linen" : ""}`}
                >
                  <span>
                    <span className="block font-medium text-charcoal">{estate.name}</span>
                    <span className="mt-1 block text-xs text-stone">{estate.location || estate.state || "Location not set"}</span>
                  </span>
                  <span className="flex items-center gap-2">
                    <span className={`border px-2 py-1 text-[10px] uppercase tracking-wider ${estate.status === "active" ? "border-green-300 text-green-700" : "border-border text-stone"}`}>
                      {estate.status}
                    </span>
                    <Pencil className="h-4 w-4 text-stone" />
                  </span>
                </button>
              </li>
            ))}
          </ul>
        )}
      </div>

      <div className="space-y-6">
        <form onSubmit={saveEstate} className="space-y-4 border border-border bg-ivory p-5">
          <div className="flex items-center justify-between">
            <h2 className="font-serif text-xl text-charcoal">{selectedEstate ? "Edit estate" : "Add estate"}</h2>
            {selectedEstate && (
              <button type="button" onClick={startNewEstate} aria-label="Close estate editor" className="text-stone hover:text-charcoal">
                <X className="h-5 w-5" />
              </button>
            )}
          </div>
          <label className="block text-xs text-stone">
            Estate name
            <input required value={form.name} onChange={(event) => {
              const name = event.target.value;
              setForm((current) => ({
                ...current,
                name,
                slug: slugEdited ? current.slug : slugify(name),
              }));
            }} className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
          </label>
          <label className="block text-xs text-stone">
            Slug
            <input required value={form.slug} onChange={(event) => {
              setSlugEdited(true);
              setForm((current) => ({ ...current, slug: event.target.value }));
            }} className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
          </label>
          <div className="grid gap-4 sm:grid-cols-2">
            <label className="block text-xs text-stone">
              Location
              <input value={form.location} onChange={(event) => setForm((current) => ({ ...current, location: event.target.value }))} className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
            </label>
            <label className="block text-xs text-stone">
              State
              <input value={form.state} onChange={(event) => setForm((current) => ({ ...current, state: event.target.value }))} className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
            </label>
          </div>
          <label className="block text-xs text-stone">
            Developer
            <input value={form.developer} onChange={(event) => setForm((current) => ({ ...current, developer: event.target.value }))} className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
          </label>
          <label className="block text-xs text-stone">
            YouTube URL or video ID
            <input value={form.youtube_video_id} onChange={(event) => setForm((current) => ({ ...current, youtube_video_id: event.target.value }))} placeholder="https://youtu.be/..." className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
          </label>
          <label className="block text-xs text-stone">
            Listing status
            <select value={form.status} onChange={(event) => setForm((current) => ({ ...current, status: event.target.value }))} className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal">
              <option value="active">Active</option>
              <option value="inactive">Inactive</option>
              <option value="archived">Archived</option>
            </select>
          </label>
          <button disabled={saving} className="inline-flex items-center gap-2 bg-charcoal px-4 py-2 text-xs uppercase tracking-wider text-ivory disabled:opacity-60">
            {saving ? <Loader2 className="h-4 w-4 animate-spin" /> : <Save className="h-4 w-4" />}
            {saving ? "Saving..." : "Save estate"}
          </button>
        </form>

        <div className="border border-border bg-ivory p-5">
          <div className="flex items-center justify-between gap-4">
            <div>
              <h2 className="font-serif text-xl text-charcoal">Estate photos</h2>
              <p className="mt-1 text-xs text-stone">JPEG, PNG, WebP or GIF; maximum 10 MB per image.</p>
            </div>
            <label className={`inline-flex cursor-pointer items-center gap-2 border border-primary px-3 py-2 text-xs uppercase tracking-wider text-primary ${!selectedEstate || uploading ? "pointer-events-none opacity-50" : ""}`}>
              {uploading ? <Loader2 className="h-4 w-4 animate-spin" /> : <Upload className="h-4 w-4" />}
              Upload
              <input type="file" accept="image/jpeg,image/png,image/webp,image/gif" multiple disabled={!selectedEstate || uploading} onChange={uploadImages} className="sr-only" />
            </label>
          </div>
          {!selectedEstate ? (
            <p className="mt-4 text-sm text-stone">Save or select an estate before uploading photos.</p>
          ) : media.length === 0 ? (
            <div className="mt-4 flex items-center gap-2 border border-dashed border-border p-6 text-sm text-stone">
              <ImagePlus className="h-5 w-5" /> No photos uploaded for this estate.
            </div>
          ) : (
            <div className="mt-4 grid grid-cols-2 gap-3 sm:grid-cols-3">
              {media.map((item) => {
                const isHero = asMetadata(item.metadata).is_hero === true;
                return (
                  <div key={item.id} className="overflow-hidden border border-border">
                    <img src={item.url} alt={item.title} className="aspect-[4/3] w-full object-cover" />
                    <div className="p-2">
                      <p className="truncate text-xs text-charcoal" title={item.title}>{item.title}</p>
                      <button
                        type="button"
                        onClick={() => void setHeroImage(item)}
                        disabled={isHero}
                        className="mt-2 text-[10px] uppercase tracking-wider text-primary disabled:text-stone"
                      >
                        {isHero ? "Hero image" : "Set as hero"}
                      </button>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>

        <div className="border border-border bg-ivory p-5">
          <div className="mb-4">
            <h2 className="font-serif text-xl text-charcoal">Pricing tiers</h2>
            <p className="mt-1 text-xs text-stone">Edit starting prices and individual plot or unit options.</p>
          </div>
          {!selectedEstate ? (
            <p className="text-sm text-stone">Save or select an estate to manage pricing.</p>
          ) : offerings.length === 0 ? (
            <p className="text-sm text-stone">No offerings are linked to this estate yet.</p>
          ) : (
            <div className="space-y-4">
              {offerings.map((offering) => (
                <div key={offering.id} className="border border-border p-4">
                  <h3 className="font-medium text-charcoal">{offering.name}</h3>
                  <div className="mt-3 grid gap-3 sm:grid-cols-[1fr_1fr_auto] sm:items-end">
                    <label className="text-xs text-stone">
                      Starting price (display)
                      <input
                        value={offering.price_from_display ?? ""}
                        onChange={(event) => setOfferings((current) => current.map((item) => item.id === offering.id ? { ...item, price_from_display: event.target.value || null } : item))}
                        className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal"
                      />
                    </label>
                    <label className="text-xs text-stone">
                      Starting price (NGN)
                      <input
                        type="number"
                        min="0"
                        step="any"
                        value={offering.price_from_amount ?? ""}
                        onChange={(event) => setOfferings((current) => current.map((item) => item.id === offering.id ? { ...item, price_from_amount: event.target.value ? Number(event.target.value) : null } : item))}
                        className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal"
                      />
                    </label>
                    <button type="button" onClick={() => void saveOfferingPrice(offering)} className="border border-primary px-3 py-2 text-xs uppercase tracking-wider text-primary">
                      Save price
                    </button>
                  </div>

                  <div className="mt-4 space-y-3">
                    {options.filter((option) => option.offering_id === offering.id).map((option) => (
                      <div key={option.id} className="grid gap-3 border-t border-border pt-3 sm:grid-cols-[1fr_1fr_1fr_auto] sm:items-end">
                        <div className="text-sm text-charcoal">{option.label}</div>
                        <label className="text-xs text-stone">
                          Tier display
                          <input
                            value={option.price_display ?? ""}
                            onChange={(event) => setOptions((current) => current.map((item) => item.id === option.id ? { ...item, price_display: event.target.value || null } : item))}
                            className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal"
                          />
                        </label>
                        <label className="text-xs text-stone">
                          Tier price (NGN)
                          <input
                            type="number"
                            min="0"
                            step="any"
                            value={option.price_amount ?? ""}
                            onChange={(event) => setOptions((current) => current.map((item) => item.id === option.id ? { ...item, price_amount: event.target.value ? Number(event.target.value) : null } : item))}
                            className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal"
                          />
                        </label>
                        <button type="button" onClick={() => void saveOptionPrice(option)} className="border border-primary px-3 py-2 text-xs uppercase tracking-wider text-primary">
                          Save tier
                        </button>
                      </div>
                    ))}
                  </div>

                  {addingTierFor === offering.id ? (
                    <form onSubmit={(event) => void addPriceTier(event, offering.id)} className="mt-4 grid gap-3 border-t border-border pt-4 sm:grid-cols-3">
                      <label className="text-xs text-stone">
                        Tier label
                        <input required value={tierDraft.label} onChange={(event) => setTierDraft((current) => ({ ...current, label: event.target.value }))} placeholder="e.g. 300 sqm" className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
                      </label>
                      <label className="text-xs text-stone">
                        Display price
                        <input value={tierDraft.price_display} onChange={(event) => setTierDraft((current) => ({ ...current, price_display: event.target.value }))} placeholder="e.g. ₦5,000,000" className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
                      </label>
                      <label className="text-xs text-stone">
                        Price (NGN)
                        <input type="number" min="0" step="any" value={tierDraft.price_amount} onChange={(event) => setTierDraft((current) => ({ ...current, price_amount: event.target.value }))} className="mt-1 w-full border border-border bg-background px-3 py-2 text-sm text-charcoal" />
                      </label>
                      <div className="flex gap-2 sm:col-span-3">
                        <button className="bg-charcoal px-3 py-2 text-xs uppercase tracking-wider text-ivory">Add tier</button>
                        <button type="button" onClick={() => setAddingTierFor(null)} className="border border-border px-3 py-2 text-xs uppercase tracking-wider text-stone">Cancel</button>
                      </div>
                    </form>
                  ) : (
                    <button
                      type="button"
                      onClick={() => {
                        setAddingTierFor(offering.id);
                        setTierDraft({ label: "", price_display: "", price_amount: "" });
                      }}
                      className="mt-4 inline-flex items-center gap-1 text-xs uppercase tracking-wider text-primary"
                    >
                      <Plus className="h-4 w-4" /> Add price tier
                    </button>
                  )}
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </section>
  );
}
