import { describe, expect, it } from "vitest";
import { getProjectBySlug, projectDetailContent, projects } from "../data/wulfri";

describe("project detail content", () => {
  it("includes why, video, and preview content for the requested estates", () => {
    const slugs = [
      "the-legacy",
      "zylus-chrystland-city",
      "wulfri-smart-city",
      "emerald-court",
      "royal-crest-estate",
      "wulfri-commercial-park",
    ];

    slugs.forEach((slug) => {
      const content = projectDetailContent[slug];

      expect(content).toBeDefined();
      expect(content?.highlights.length).toBeGreaterThan(0);
      expect(content?.galleryPreview.length).toBeGreaterThan(0);
    });
  });

  it("lists all 18 active catalogue projects and omits the four legacy demo listings", () => {
    expect(projects).toHaveLength(18);

    const slugs = projects.map((project) => project.slug);
    expect(slugs).toEqual(expect.arrayContaining([
      "manny-estate",
      "marula-park",
      "ibudo-wura",
      "beacon-apartment-phase-2",
      "zylus-prime-resort",
      "capital-gardens-estate",
      "mapple-ville-estate",
      "woodsville-estate",
      "the-cove",
      "zylus-imperial-court",
      "rentizy-apartment",
    ]));
    expect(slugs).not.toEqual(expect.arrayContaining([
      "wulfri-smart-city",
      "emerald-court",
      "royal-crest-estate",
      "wulfri-commercial-park",
    ]));
  });

  it("keeps source records without confirmed pricing or categories unclassified", () => {
    for (const slug of ["zylus-prime-resort", "zylus-imperial-court", "rentizy-apartment"]) {
      const project = getProjectBySlug(slug);
      expect(project?.type).toBe("Unspecified");
      expect(project?.status).toBe("Details Pending");
      expect(project?.priceFrom).toBe("Price on request");
      expect(project?.pricingTiers).toBeUndefined();
    }
  });

  it("preserves verified imported prices for housing options", () => {
    expect(getProjectBySlug("manny-estate")?.pricingTiers?.map((tier) => [tier.title, tier.plans[0]?.value])).toEqual([
      ["2-bedroom terrace bungalow (shell)", "₦40M"],
      ["3-bedroom terrace bungalow (shell)", "₦50M"],
    ]);
  });
});
