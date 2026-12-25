"use client";

import TurnstileWidget, { resetTurnstile } from "@/components/TurnstileWidget";

import { FormEvent, useMemo, useRef, useState } from "react";
import {
  countries,
  levels,
  subjects,
  coreSubjects,
  supportTypes,
} from "@/lib/tutoring-data";

type Props = {
  compact?: boolean;
  defaultSubject?: string;
  defaultLevel?: string;
  defaultTopic?: string;
  defaultSupportType?: string;
  defaultAvailability?: string;
  submitLabel?: string;
  defaultCountry?: string;
  defaultCurrency?: "GBP" | "USD" | "CAD";
  defaultSource?: string;
};

const supportTypePresentation: Record<
  string,
  {
    label: string;
  }
> = {
  "Regular 1:1 tutoring": {
    label: "Regular tutoring",
  },
  "One-off topic session": {
    label: "One-off topic",
  },
  "Exam preparation": {
    label: "Exam preparation",
  },
  "University module support": {
    label: "University module",
  },
  "Master’s support": {
    label: "Master’s study",
  },
  "Statistics & data analysis tutoring": {
    label: "Statistics & data analysis",
  },
  "Research / dissertation support": {
    label: "Research & dissertation",
  },
  "Software / coding support": {
    label: "Software & coding",
  },
  "Not sure yet": {
    label: "Not sure yet",
  },
};

type Status = {
  type: "idle" | "loading" | "success" | "error";
  message?: string;
  reference?: string;
  mode?: string;
};

export default function TutoringLeadForm({
  compact = false,
  defaultSubject = "",
  defaultLevel = "",
  defaultTopic = "",
  defaultSupportType = "",
  defaultAvailability = "",
  submitLabel,
  defaultCountry = "",
  defaultCurrency = "GBP",
  defaultSource = "website",
}: Props) {
  // Keep the main catalogue focused, but honour older subject links.
  const subjectOptions = useMemo(() => {
    const legacy = subjects.find(subject => subject.name === defaultSubject);
    return legacy && !coreSubjects.some(subject => subject.slug === legacy.slug)
      ? [...coreSubjects, legacy]
      : coreSubjects;
  }, [defaultSubject]);
  const subjectExists = subjectOptions.some(subject => subject.name === defaultSubject) || defaultSubject === "Other";
  const levelOptions = useMemo(() => {
    const adultLevels = ["Undergraduate", "Master's", "PhD / Research", "Professional / Continuing Learning"];
    return levels.includes(defaultLevel) && !adultLevels.includes(defaultLevel)
      ? [...adultLevels, defaultLevel]
      : adultLevels;
  }, [defaultLevel]);

  const levelExists = useMemo(
    () => levels.includes(defaultLevel),
    [defaultLevel]
  );

  const supportTypeExists = useMemo(
    () => supportTypes.includes(defaultSupportType),
    [defaultSupportType]
  );

  const [status, setStatus] = useState<Status>({
    type: "idle",
  });

  const submissionLock = useRef(false);

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();

    if (submissionLock.current) return;
    const formElement = event.currentTarget;
    const formData = new FormData(formElement);
    if (!String(formData.get("cf-turnstile-response") || "").trim()) {
      setStatus({ type: "error", message: "Please complete human verification before sending." });
      return;
    }
    submissionLock.current = true;
    setStatus({ type: "loading" });

    const payload: Record<string, FormDataEntryValue | string> =
      Object.fromEntries(formData.entries());

    const params = new URLSearchParams(window.location.search);

    payload.source = "website";
    payload.landingPage = window.location.origin + window.location.pathname;
    // Never store private MAT links in acquisition attribution.
    let referrer = "";
    try {
      if (document.referrer) {
        const ref = new URL(document.referrer);
        const privatePath = /^\/(admin|tutor|portal|intake|feedback|tutor-reference|email-preferences)(\/|$)/.test(ref.pathname);
        referrer = privatePath ? ref.origin : ref.origin + ref.pathname;
      }
    } catch { /* An invalid referrer is not needed to submit an enquiry. */ }
    payload.referrer = referrer;

    payload.utmSource = params.get("utm_source") || "";
    payload.utmMedium = params.get("utm_medium") || "";
    payload.utmCampaign = params.get("utm_campaign") || "";
    payload.utmTerm = params.get("utm_term") || "";
    payload.utmContent = params.get("utm_content") || "";

    payload.referralCode =
      params.get("ref") || "";
    payload.source = defaultSource || "website";
    payload.currency = payload.country === "United States" ? "USD" : payload.country === "Canada" ? "CAD" : payload.country ? "GBP" : defaultCurrency;

    try {
      const response = await fetch("/api/tutoring-lead", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          ...payload,
          turnstileToken: String(
            formData.get(
              "cf-turnstile-response",
            ) || "",
          ),
        }),
      });

      const data = await response.json();

      if (!response.ok || data?.ok !== true) {
        throw new Error(
          data.error || "Could not submit your tutoring request."
        );
      }

      formElement.reset();

      setStatus({
        type: "success",
        message: data.message,
        reference: data.reference,
        mode: data.mode,
      });
    } catch (error) {
      console.error("Tutoring request failed.");
      resetTurnstile();

      setStatus({
        type: "error",
        message:
          error instanceof Error
            ? error.message
            : "Something went wrong. Please try again.",
      });
    } finally {
      submissionLock.current = false;
    }
  }

  if (status.type === "success") {
    return (
      <div className="form-success" role="status">
        {status.mode !== "demo" && <span className="success-mark" aria-hidden="true">✓</span>}

        <h3>{status.mode === "demo" ? "Test request only — not saved" : "Request received"}</h3>

        <p className="form-success-intro">
          {status.message ||
            "Thank you. We have your tutoring request and will review the academic context before suggesting the next step."}
        </p>

        {status.mode !== "demo" && status.reference && (
          <div className="reference">
            Your reference: <strong>{status.reference}</strong>
          </div>
        )}

        {status.mode === "demo" && (
          <p className="form-note">
            Development mode: this request was not stored.
          </p>
        )}

        {status.mode !== "demo" && (
          <div className="form-success-next">
            <strong>What happens next</strong>

            <div className="form-success-steps">
              <div>
                <span>1</span>
                <p>We review your subject, level and learning need.</p>
              </div>

              <div>
                <span>2</span>
                <p>We identify suitable tutoring support for the request.</p>
              </div>

              <div>
                <span>3</span>
                <p>We contact you with the proposed support and exact price. Nothing is booked and no payment is taken until you decide to proceed.</p>
              </div>
            </div>
          </div>
        )}

        <div className="form-success-actions">
          <a
            className="button button-primary"
            href="/learn"
          >
            Explore free learning resources
          </a>

          <button
            className="button button-secondary"
            type="button"
            onClick={() =>
              setStatus({
                type: "idle",
              })
            }
          >
            Submit another request
          </button>
        </div>
      </div>
    );
  }

  return (
    <form
      id="tutoring-enquiry-form"
      name="tutoring_enquiry"
      className={`lead-form ${compact ? "lead-form-compact" : ""}`}
      onSubmit={submit}
      aria-busy={status.type === "loading"}
    >
      <input
        className="honeypot"
        name="companyWebsite"
        tabIndex={-1}
        autoComplete="off"
        aria-hidden="true"
      />

      <div className="lead-form-groups">
        <section className="lead-form-group">
          {!compact && (
            <div className="lead-form-group-head">
              <span>01</span>
              <div>
                <strong>Study details</strong>

              </div>
            </div>
          )}

          <div className="form-grid">
            <label>
              <span>Subject</span>
              <select
                name="subject"
                required
                defaultValue={subjectExists ? defaultSubject : ""}
              >
                <option value="" disabled>
                  Choose a subject
                </option>
                {subjectOptions.map(subject => (
                  <option key={subject.slug} value={subject.name}>{subject.name}</option>
                ))}
                <option value="Other">Other</option>
              </select>
            </label>

            <label>
              <span>Academic level</span>
              <select
                name="level"
                required
                defaultValue={levelExists ? defaultLevel : ""}
              >
                <option value="" disabled>
                  Choose your academic level
                </option>
                {levelOptions.map((level) => (
                  <option key={level} value={level}>
                    {level}
                  </option>
                ))}
              </select>
            </label>

            <label className="form-span-2">
              <span>
                Topic or module{" "}
                <small>(optional)</small>
              </span>
              <input
                name="topic"
                type="text"
                maxLength={240}
                defaultValue={defaultTopic}
                placeholder="e.g. Regression or RNA sequencing"
              />
            </label>

            <label className="form-span-2">
              <span>Country / region</span>
              <select
                name="country"
                required
                defaultValue={
                  countries.includes(defaultCountry)
                    ? defaultCountry
                    : ""
                }
              >
                <option value="" disabled>
                  Choose your country / region
                </option>
                {countries.map((country) => (
                  <option key={country} value={country}>
                    {country}
                  </option>
                ))}
              </select>
            </label>
          </div>
        </section>

        <section className="lead-form-group">
          {!compact && (
            <div className="lead-form-group-head">
              <span>02</span>
              <div>
                <strong>Learning goals</strong>

              </div>
            </div>
          )}

          <div className="form-grid">
            <label className="form-span-2">
              <span>Type of support</span>
              <select name="supportType" required defaultValue={supportTypeExists ? defaultSupportType : ""}>
                <option value="" disabled>Choose an option</option>
                {supportTypes.map(type => <option key={type} value={type}>{supportTypePresentation[type]?.label || type}</option>)}
              </select>
            </label>

            <label className="form-span-2 lead-requirements-field">
              <span>What would you like help with?</span>
              <textarea
                name="requirements"
                required
                minLength={20}
                maxLength={5000}
                rows={4}
                placeholder={defaultTopic ? `What would you like to understand about ${defaultTopic}?` : "Describe the topic, difficulty and what you want to achieve."}
              />
              <small className="lead-requirements-note">Please include at least 20 characters. Mention any software or deadline if relevant.</small>
            </label>

            <details className="lead-form-optional-details form-span-2" open={defaultAvailability ? true : undefined}>
              <summary>
                <span>
                  Availability
                </span>

                <small>
                  Optional
                </small>
              </summary>

              <div className="lead-form-optional-grid">
                <label>
                  <span>
                    Preferred availability or session plan
                  </span>

                  <input
                    name="availability"
                    type="text"
                    maxLength={500}
                    defaultValue={defaultAvailability}
                    placeholder="e.g. Tuesday and Thursday evenings"
                  />
                </label>

                <label>
                  <span>
                    How soon would you like to start?
                  </span>

                  <select
                    name="urgency"
                    defaultValue=""
                  >
                    <option value="">
                      No preference
                    </option>

                    <option value="As soon as possible">
                      As soon as possible
                    </option>

                    <option value="Within 1 week">
                      Within 1 week
                    </option>

                    <option value="Within 2–4 weeks">
                      Within 2–4 weeks
                    </option>

                    <option value="Flexible">
                      Flexible
                    </option>
                  </select>
                </label>
              </div>
            </details>
          </div>
        </section>

        <section className="lead-form-group lead-final-step-group">
          {!compact && (
            <div className="lead-form-group-head">
              <span>02</span>

              <div>
                <strong>Contact details</strong>


              </div>
            </div>
          )}

          <div className="lead-final-step">
            <div className="form-grid">
              <label>
                <span>Full name</span>

                <input
                  name="name"
                  maxLength={120}
                  required
                  autoComplete="name"
                  placeholder="Your name"
                />
              </label>

              <label>
                <span>Email</span>

                <input
                  type="email"
                  name="email"
                  maxLength={240}
                  required
                  autoComplete="email"
                  placeholder="you@example.com"
                />
              </label>
            </div>

            <div className="lead-final-consents">
              <label className="consent-row">
                <input
                  type="checkbox"
                  name="ageConfirmation"
                  value="yes"
                  required
                />

                <span>
                  I confirm that I am aged 18 or over.
                </span>
              </label>

              <label className="consent-row">
                <input
                  type="checkbox"
                  name="consent"
                  value="yes"
                  required
                />

                <span>
                  I agree that My Academic Tutor may contact me
                  about this request.
                </span>
              </label>
            </div>

            <p className="form-note">We use your details to review and respond to this request. Read our <a href="/privacy">privacy notice</a>. Please do not include patient information, passwords or other sensitive personal data.</p>
            <TurnstileWidget action="tutoring_enquiry" />

            <div className="lead-final-submit">
              <button
                className="button button-primary submit-button"
                disabled={status.type === "loading"}
                type="submit"
              >
                {status.type === "loading"
                  ? "Sending…"
                  : submitLabel ||
                    (compact
                      ? "Request tutoring"
                      : "Send enquiry")}
              </button>

              {!compact && (
                <small>
                  No booking or payment is made when you send this enquiry.
                </small>
              )}
            </div>

            {status.type === "error" && (
              <p
                className="form-error"
                role="alert"
              >
                {status.message}
              </p>
            )}
          </div>
        </section>
      </div>

    </form>
  );
}
