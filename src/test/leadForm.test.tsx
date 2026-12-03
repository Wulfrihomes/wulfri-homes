import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import { MemoryRouter } from "react-router-dom";
import { LeadForm } from "@/components/LeadForm";
import { submitLead } from "@/lib/leads";

vi.mock("@/lib/leads", () => ({
  submitLead: vi.fn(),
}));

const mockedSubmitLead = vi.mocked(submitLead);

function renderLeadForm() {
  render(
    <MemoryRouter>
      <LeadForm source="Project Page" projectInterest="Test Estate" />
    </MemoryRouter>
  );
  const form = document.querySelector("form");
  if (!form) throw new Error("Lead form was not rendered");
  return form;
}

function enterValidLead(form: HTMLFormElement) {
  fireEvent.change(form.querySelector('[name="fullName"]')!, {
    target: { value: "Test Buyer" },
  });
  fireEvent.change(form.querySelector('[name="email"]')!, {
    target: { value: "buyer@example.test" },
  });
  fireEvent.change(form.querySelector('[name="phone"]')!, {
    target: { value: "+2348012345678" },
  });
}

describe("LeadForm submission", () => {
  beforeEach(() => {
    vi.clearAllMocks();
  });

  it.each([
    ["300 SQM", "300sqm"],
    ["500 SQM", "500sqm"],
    ["550 SQM", "550sqm"],
    ["600 SQM", "600sqm"],
    ["1,000 SQM / Commercial", "1000sqm"],
  ])("submits the correct plot size for %s", async (label, value) => {
    mockedSubmitLead.mockResolvedValue({ error: null });
    const form = renderLeadForm();
    enterValidLead(form);

    fireEvent.change(form.querySelector('[name="plotSize"]')!, {
      target: { value },
    });
    fireEvent.submit(form);

    await screen.findByText("Thank You!");
    expect(mockedSubmitLead).toHaveBeenCalledWith(
      expect.objectContaining({ plot_size: value })
    );
    expect(
      form.querySelector(`[name="plotSize"] option[value="${value}"]`)
    ).toHaveTextContent(label);
  });

  it("shows success only after the lead helper confirms insertion", async () => {
    mockedSubmitLead.mockResolvedValue({ error: null });
    const form = renderLeadForm();
    enterValidLead(form);

    fireEvent.submit(form);

    expect(await screen.findByText("Thank You!")).toBeInTheDocument();
    expect(mockedSubmitLead).toHaveBeenCalledTimes(1);
    expect(mockedSubmitLead).toHaveBeenCalledWith(
      expect.objectContaining({
        full_name: "Test Buyer",
        email: "buyer@example.test",
        phone: "+2348012345678",
        project_interest: "Test Estate",
        source: "Project Page",
      })
    );
    expect(mockedSubmitLead.mock.calls[0][0]).not.toHaveProperty("status");
    expect(mockedSubmitLead.mock.calls[0][0]).not.toHaveProperty("admin_notes");
    expect(mockedSubmitLead.mock.calls[0][0]).not.toHaveProperty("assigned_to");
  });

  it("shows the submission error and does not report success", async () => {
    mockedSubmitLead.mockResolvedValue({ error: "Database unavailable" });
    const form = renderLeadForm();
    enterValidLead(form);

    fireEvent.submit(form);

    expect(await screen.findByRole("alert")).toHaveTextContent(
      "Database unavailable"
    );
    expect(screen.queryByText("Thank You!")).not.toBeInTheDocument();
  });

  it("ignores duplicate submits while a request is pending", async () => {
    let resolveSubmission!: (result: { error: null }) => void;
    mockedSubmitLead.mockReturnValue(
      new Promise((resolve) => {
        resolveSubmission = resolve;
      })
    );
    const form = renderLeadForm();
    enterValidLead(form);

    fireEvent.submit(form);
    fireEvent.submit(form);

    expect(mockedSubmitLead).toHaveBeenCalledTimes(1);
    expect(screen.getByRole("button", { name: /Submitting/i })).toBeDisabled();

    resolveSubmission({ error: null });
    await waitFor(() => expect(screen.getByText("Thank You!")).toBeInTheDocument());
  });

  it("keeps required contact fields and native email validation", () => {
    const form = renderLeadForm();
    const name = form.querySelector<HTMLInputElement>('[name="fullName"]');
    const email = form.querySelector<HTMLInputElement>('[name="email"]');
    const phone = form.querySelector<HTMLInputElement>('[name="phone"]');

    expect(name).toBeRequired();
    expect(email).toBeRequired();
    expect(email).toHaveAttribute("type", "email");
    expect(phone).toBeRequired();
    expect(email?.checkValidity()).toBe(false);
  });
});
