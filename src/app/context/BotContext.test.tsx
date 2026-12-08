// @vitest-environment jsdom
import { cleanup, fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { BotProvider, useBot } from "./BotContext";

function SignalHistoryProbe() {
  const { signals, clearSignals } = useBot();

  return (
    <>
      <span>{signals.length}</span>
      <button onClick={clearSignals}>Clear history</button>
      <ul>
        {signals.map((signal) => (
          <li key={signal.id}>{signal.id}</li>
        ))}
      </ul>
    </>
  );
}

describe("signal history persistence", () => {
  const serverSignals = Array.from({ length: 55 }, (_, index) => {
    const timestamp = new Date(Date.UTC(2025, 0, 1, 0, 0, index)).toISOString();
    return {
      id: `signal-${index}`,
      pair: "EUR/USD",
      direction: "BUY",
      entry: timestamp,
      created_at: timestamp,
    };
  });

  beforeEach(() => {
    localStorage.clear();
    vi.stubGlobal(
      "fetch",
      vi.fn(async (input: RequestInfo | URL) => ({
        ok: true,
        json: async () =>
          String(input).endsWith("/signals") ? { ok: true, signals: serverSignals } : {},
      })) as unknown as typeof fetch,
    );
  });

  afterEach(() => {
    cleanup();
    vi.unstubAllGlobals();
  });

  it("loads more than 50 signals and keeps cleared server history hidden after remount", async () => {
    const firstRender = render(
      <BotProvider>
        <SignalHistoryProbe />
      </BotProvider>,
    );

    await waitFor(() => expect(screen.getByText("signal-54")).toBeInTheDocument());
    expect(screen.getByText("55")).toBeInTheDocument();

    fireEvent.click(screen.getByRole("button", { name: "Clear history" }));
    expect(screen.getByText("0")).toBeInTheDocument();
    expect(localStorage.getItem("frk_signals_cleared_at")).not.toBeNull();
    firstRender.unmount();

    render(
      <BotProvider>
        <SignalHistoryProbe />
      </BotProvider>,
    );

    await waitFor(() => expect(screen.getByText("0")).toBeInTheDocument());
    expect(screen.queryByText("signal-54")).not.toBeInTheDocument();
  });
});
