import { beforeEach, describe, expect, it, vi } from "vitest";

const { from, insert } = vi.hoisted(() => {
  const insert = vi.fn();
  return {
    insert,
    from: vi.fn(() => ({ insert })),
  };
});

vi.mock("@/integrations/supabase/client", () => ({
  supabase: { from },
}));

import { submitLead } from "@/lib/leads";

describe("submitLead", () => {
  beforeEach(() => {
    vi.clearAllMocks();
    insert.mockResolvedValue({ error: null });
    window.history.replaceState(
      {},
      "",
      "/?utm_source=campaign-source&utm_medium=email&utm_campaign=summer"
    );
  });

  it("inserts only the public lead fields and captured attribution", async () => {
    const result = await submitLead({
      full_name: " Test Buyer ",
      email: "buyer@example.test",
      phone: "+2348012345678",
      country: "Nigeria",
      project_interest: "Test Estate",
      plot_size: "300sqm",
      payment_plan: "outright",
      budget: "under-5m",
      timeline: "immediate",
      buyer_type: "individual",
      message: "Please call me",
      source: "Project Page",
    });

    expect(result).toEqual({ error: null });
    expect(from).toHaveBeenCalledWith("leads");
    expect(insert).toHaveBeenCalledWith({
      full_name: "Test Buyer",
      email: "buyer@example.test",
      phone: "+2348012345678",
      country: "Nigeria",
      project_interest: "Test Estate",
      plot_size: "300sqm",
      payment_plan: "outright",
      budget: "under-5m",
      timeline: "immediate",
      buyer_type: "individual",
      message: "Please call me",
      source: "Project Page",
      utm_source: "campaign-source",
      utm_medium: "email",
      utm_campaign: "summer",
    });
  });

  it("rejects invalid input without calling Supabase", async () => {
    const result = await submitLead({
      full_name: "Test Buyer",
      email: "not-an-email",
      phone: "+2348012345678",
    });

    expect(result.error).toBe("Valid email required");
    expect(insert).not.toHaveBeenCalled();
  });
});
