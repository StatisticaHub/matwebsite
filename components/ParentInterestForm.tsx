'use client';
import { useState, type FormEvent } from 'react';
import Link from 'next/link';
import TurnstileWidget, { resetTurnstile } from '@/components/TurnstileWidget';
import { parentSubjects, parentLevels, parentAgeBands, parentCountries } from '@/lib/parent-interest';
export default function ParentInterestForm() {
  const [status, setStatus] = useState<'idle' | 'sending' | 'success' | 'error'>('idle');
  const [message, setMessage] = useState('');
  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const data = new FormData(event.currentTarget);
    setStatus('sending');
    try {
      const response = await fetch('/api/parent-interest', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ ...Object.fromEntries(data), turnstileToken: data.get('cf-turnstile-response') }) });
      const result = await response.json();
      if (!response.ok || result.ok !== true) throw new Error(result.error || 'Unable to register interest.');
      setStatus('success');
    } catch (error) {
      setMessage(error instanceof Error ? error.message : 'Please try again.');
      setStatus('error');
      resetTurnstile();
    }
  }
  if (status === 'success') return <div className="form-success" role="status"><h2>Interest registered</h2><p>Thank you. This is not an admission or booking. We may contact you about future availability.</p><Link href="/safeguarding">Safeguarding information</Link></div>;
  return <form className="lead-form" onSubmit={submit}>
    <input className="honeypot" name="companyWebsite" tabIndex={-1} autoComplete="off" aria-hidden="true" />
    <div className="form-grid">
      <label className="form-span-2"><span>Parent or guardian email</span><input type="email" name="email" autoComplete="email" required maxLength={254} /></label>
      <label><span>Country / region</span><select name="country" required defaultValue=""><option value="" disabled>Choose country</option>{parentCountries.map(v=><option key={v}>{v}</option>)}</select></label>
      <label><span>Learner age band</span><select name="ageBand" required defaultValue=""><option value="" disabled>Choose age band</option>{parentAgeBands.map(v=><option key={v}>{v}</option>)}</select></label>
      <label><span>Curriculum / level</span><select name="level" required defaultValue=""><option value="" disabled>Choose level</option>{parentLevels.map(v=><option key={v}>{v}</option>)}</select></label>
      <label><span>Subject</span><select name="subject" required defaultValue=""><option value="" disabled>Choose subject</option>{parentSubjects.map(v=><option key={v}>{v}</option>)}</select></label>
    </div>
    <p className="form-note">Do not provide a child's name, contact details, date of birth, school or documents. Use your own email address.</p>
    <div className="lead-final-consents">
      <label className="consent-row"><input name="adultGuardian" value="yes" type="checkbox" required/><span>I am aged 18 or over and am the learner's parent or legal guardian.</span></label>
      <label className="consent-row"><input name="contactPermission" value="yes" type="checkbox" required/><span>I agree to be contacted about future tutoring availability and have read the <Link href="/privacy">privacy notice</Link>.</span></label>
    </div>
    <TurnstileWidget action="parent_interest" />
    <button className="button button-primary" disabled={status === 'sending'} type="submit">{status === 'sending' ? 'Sending…' : 'Register interest'}</button>
    {status === 'error' && <p className="form-error" role="alert">{message}</p>}
  </form>;
}
