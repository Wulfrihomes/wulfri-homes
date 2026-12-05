import { fireEvent, render, screen } from "@testing-library/react";
import { MemoryRouter } from "react-router-dom";
import { describe, expect, it } from "vitest";
import Projects from "@/pages/Projects";

describe("projects catalogue", () => {
  it("searches project names without case sensitivity and combines with type filters", () => {
    render(
      <MemoryRouter>
        <Projects />
      </MemoryRouter>
    );

    expect(screen.getByText("18")).toBeInTheDocument();

    const search = screen.getByRole("searchbox", { name: "Search projects" });
    fireEvent.change(search, { target: { value: "mAnNy eStAtE" } });

    expect(screen.getByText("1")).toBeInTheDocument();
    expect(screen.getByText("Manny Estate")).toBeInTheDocument();
    expect(screen.queryByText("Marula Park")).not.toBeInTheDocument();

    fireEvent.click(screen.getByRole("button", { name: "Housing" }));
    expect(screen.getByText("1")).toBeInTheDocument();

    fireEvent.change(search, { target: { value: "no matching project" } });
    expect(screen.getByText("No projects match your filters.")).toBeInTheDocument();
  });
});
