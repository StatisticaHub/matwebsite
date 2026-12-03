"use client";

import Link from "next/link";
import { FormEvent, useMemo, useRef, useState } from "react";
import { usePathname } from "next/navigation";

type Message = {
  role: "user" | "assistant";
  content: string;
};

type SuggestedLink = {
  label: string;
  href: string;
};

const starters = [
  "Explain confidence intervals",
  "Which MAT course should I start?",
  "Help me understand regression assumptions",
];

export default function AskMatWidget() {
  const pathname = usePathname();

  const hidden =
    pathname === "/admin" ||
    pathname.startsWith("/admin/") ||
    pathname === "/portal" ||
    pathname.startsWith("/portal/") ||
    pathname === "/tutor" ||
    pathname.startsWith("/tutor/");

  const [open, setOpen] = useState(false);
  const [input, setInput] = useState("");
  const [messages, setMessages] = useState<Message[]>([]);
  const [links, setLinks] = useState<SuggestedLink[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  const listRef = useRef<HTMLDivElement>(null);

  const conversationStarted = messages.length > 0;

  const canSend = useMemo(
    () => input.trim().length > 0 && !loading,
    [input, loading],
  );

  if (hidden) {
    return null;
  }

  async function sendMessage(content: string) {
    const trimmed = content.trim();

    if (!trimmed || loading) {
      return;
    }

    const nextMessages: Message[] = [
      ...messages,
      {
        role: "user",
        content: trimmed,
      },
    ];

    setMessages(nextMessages);
    setInput("");
    setError("");
    setLinks([]);
    setLoading(true);

    requestAnimationFrame(() => {
      listRef.current?.scrollTo({
        top: listRef.current.scrollHeight,
        behavior: "smooth",
      });
    });

    try {
      const response = await fetch("/api/ai-tutor", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          messages: nextMessages,
        }),
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(
          data?.error ||
            "MAT Study Assistant is temporarily unavailable.",
        );
      }

      setMessages((current) => [
        ...current,
        {
          role: "assistant",
          content: data.answer,
        },
      ]);

      setLinks(
        Array.isArray(data.links)
          ? data.links
          : [],
      );
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : "MAT Study Assistant is temporarily unavailable.",
      );
    } finally {
      setLoading(false);

      requestAnimationFrame(() => {
        setTimeout(() => {
          listRef.current?.scrollTo({
            top: listRef.current.scrollHeight,
            behavior: "smooth",
          });
        }, 50);
      });
    }
  }

  async function handleSubmit(
    event: FormEvent<HTMLFormElement>,
  ) {
    event.preventDefault();
    await sendMessage(input);
  }

  return (
    <div
      className={`ask-mat-shell ${open ? "is-open" : ""}`}
      aria-live="polite"
    >
      {open ? (
        <section
          className="ask-mat-panel"
          aria-label="MAT Study Assistant"
        >
          <header className="ask-mat-header">
            <div className="ask-mat-brand">
              <span className="ask-mat-mark">
                ✦
              </span>

              <div>
                <strong>
                  MAT Study Assistant
                </strong>

                <small>
                  AI learning support
                </small>
              </div>
            </div>

            <button
              type="button"
              className="ask-mat-close"
              onClick={() => setOpen(false)}
              aria-label="Close MAT Study Assistant"
            >
              ×
            </button>
          </header>

          <div
            className="ask-mat-body"
            ref={listRef}
          >
            {!conversationStarted ? (
              <div className="ask-mat-welcome">
                <span className="ask-mat-welcome-icon">
                  ✦
                </span>

                <h2>
                  What would you like to understand?
                </h2>

                <p>
                  Ask about an academic concept, a MAT course,
                  or where to start learning.
                </p>

                <div className="ask-mat-starters">
                  {starters.map((starter) => (
                    <button
                      type="button"
                      key={starter}
                      onClick={() =>
                        void sendMessage(starter)
                      }
                    >
                      {starter}
                    </button>
                  ))}
                </div>
              </div>
            ) : (
              <div className="ask-mat-messages">
                {messages.map((message, index) => (
                  <div
                    key={`${message.role}-${index}`}
                    className={`ask-mat-message is-${message.role}`}
                  >
                    {message.role === "assistant" ? (
                      <span className="ask-mat-message-mark">
                        ✦
                      </span>
                    ) : null}

                    <div>
                      {message.content}
                    </div>
                  </div>
                ))}

                {loading ? (
                  <div className="ask-mat-message is-assistant">
                    <span className="ask-mat-message-mark">
                      ✦
                    </span>

                    <div className="ask-mat-thinking">
                      <i />
                      <i />
                      <i />
                    </div>
                  </div>
                ) : null}

                {error ? (
                  <div className="ask-mat-error">
                    {error}
                  </div>
                ) : null}

                {!loading && links.length ? (
                  <div className="ask-mat-links">
                    {links.map((link) => (
                      <Link
                        href={link.href}
                        key={link.href}
                        onClick={() => setOpen(false)}
                      >
                        {link.label}
                        <span>→</span>
                      </Link>
                    ))}
                  </div>
                ) : null}
              </div>
            )}
          </div>

          <form
            className="ask-mat-form"
            onSubmit={handleSubmit}
          >
            <div className="ask-mat-input-wrap">
              <textarea
                value={input}
                onChange={(event) =>
                  setInput(event.target.value)
                }
                placeholder="Ask MAT a question…"
                rows={1}
                maxLength={6000}
                onKeyDown={(event) => {
                  if (
                    event.key === "Enter" &&
                    !event.shiftKey
                  ) {
                    event.preventDefault();

                    if (canSend) {
                      void sendMessage(input);
                    }
                  }
                }}
              />

              <button
                type="submit"
                disabled={!canSend}
                aria-label="Send question"
              >
                ↑
              </button>
            </div>

            <small>
              AI can make mistakes. For personalised teaching,
              request a MAT tutor.
            </small>
          </form>
        </section>
      ) : null}

      <button
        type="button"
        className="ask-mat-launcher"
        onClick={() => setOpen((value) => !value)}
        aria-expanded={open}
        aria-label={
          open
            ? "Close MAT Study Assistant"
            : "Open MAT Study Assistant"
        }
      >
        <span>✦</span>
        <strong>Ask MAT</strong>
      </button>
    </div>
  );
}
