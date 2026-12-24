import type { Metadata } from "next";
import Link from "next/link";
import MatPolicyPage from "@/components/MatPolicyPage";

export const metadata: Metadata = { title: "Terms of service", description: "The conditions for personalised tutoring, payment, cancellation and use of My Academic Tutor learning services." };

export default function Page() {
  return <MatPolicyPage title="Terms of service" description="The conditions for personalised tutoring, payment, cancellation and use of My Academic Tutor learning services." sections={[
    { id: "scope", title: "About MAT and these terms", content: <>
      <p>My Academic Tutor (MAT, we, us) provides online tuition and learning support under its current trading name. These terms apply to current tutoring and related learning services. Before you agree to pay, we will provide the contracting trader’s legal identity, geographical address, contact details, agreed service and applicable contract information. Nothing here limits mandatory consumer rights.</p><p>Public learning resources may be accessed free of charge. Courses described as forthcoming are not an offer of enrolment. Personalised tutoring is currently for learners aged 18 or over only; see our <Link href="/safeguarding">safeguarding policy</Link>.</p>
    </> },
    { id: "agreement", title: "Enquiries and agreement", content: <>
      <p>An enquiry does not oblige you to buy. We will confirm the proposed service, lesson duration, tutor arrangements, price including applicable taxes and charges, payment schedule, cancellation arrangements and any contract duration before you accept. A contract is formed when the agreed offer is accepted through the stated booking or written confirmation process. We will provide the contract information in a form you can retain, such as email.</p>
    </> },
    { id: "fees", title: "Fees, payments and invoices", content: <>
      <p>Fees depend on subject, level, teaching format and tutor availability. Your agreed rate and currency apply; free trials or waived fees only apply where expressly agreed. We will explain payment instructions and any prepaid balance or package conditions before purchase. Only use the agreed payment route. Do not send card information, passwords or verification codes to tutors or through email. We will not impose undisclosed charges.</p>
    </> },
    { id: "statutory-cancellation", title: "Statutory cancellation rights", content: <>
      <p>For qualifying UK consumer distance or off-premises service contracts, you normally have 14 days after the contract is made to cancel without giving a reason. A longer period may apply if required cancellation information was not supplied. To cancel, send a clear statement to <a href="mailto:contact@myacademictutor.com">contact@myacademictutor.com</a> or use the cancellation form supplied with your agreement. You may use the following wording, but it is not compulsory: “I give notice that I cancel my tutoring service contract”, followed by your name, booking reference, contract date and address.</p><p>If you request lessons before the cancellation period ends, we must obtain your express request and provide the required information. If you then cancel, you may owe a proportionate amount for services actually supplied, where the legal conditions are met. Your right to cancel ends on full performance during that period only if the statutory requirements are satisfied, including your express request and acknowledgement of the loss of that right on full performance. Where required, refunds will be made within 14 days of notice, using the original payment method unless you agree otherwise, without a refund fee.</p>
    </> },
    { id: "course-access", title: "Structured courses and digital materials", content: <>
      <p>Course enquiries do not create an enrolment or payment obligation. Before purchase, the agreed offer must explain the total price, access period, technical requirements, included teaching or feedback, and applicable cancellation rights. Where digital content is supplied during a statutory cancellation period, any loss of the right to cancel must meet the applicable legal conditions, including prior express consent and acknowledgement where required. Access to a course must not be treated as automatic waiver of cancellation rights for tutoring services. Statutory remedies remain available.</p>
    </> },
    { id: "booking-changes", title: "Session changes, missed lessons and refunds", content: <>
      <p>Please contact MAT promptly if you cannot attend. Any contractual notice period or missed-session charge must be disclosed and agreed before booking, be fair and proportionate, and respect statutory rights. A charge must not be an unfair penalty; no blanket non-refundable rule applies. If MAT or its tutor cancels, you may choose a suitable replacement lesson or a refund for the paid service not supplied. If a technical problem prevents a lesson, we will review the circumstances and offer appropriate rescheduling or a refund where due. Unused prepayments will be handled under the agreed fair terms and applicable law. Statutory cancellation and consumer remedies take priority over booking rules.</p>
    </> },
    { id: "teaching", title: "Teaching standards and academic integrity", content: <>
      <p>MAT will provide services with reasonable care and skill. We aim to match tuition to the agreed academic objectives and may adapt teaching methods to the learner’s needs. Tutors do not guarantee grades, admission, employment, publication or particular research results. Students must comply with institutional rules and our <Link href="/academic-integrity">academic integrity policy</Link>. We may refuse requests for cheating, impersonation or other improper assistance and offer lawful educational alternatives.</p>
    </> },
    { id: "accounts", title: "Accounts and professional conduct", content: <>
      <p>Private accounts are for the authorised user. Keep login credentials and links confidential; do not access another person’s records, impersonate anyone or upload unlawful or confidential material without authority. Users must behave respectfully. MAT may restrict or suspend access where reasonably necessary for safety, security or serious misconduct, with appropriate explanation where practicable and without removing statutory remedies or data rights.</p>
    </> },
    { id: "materials", title: "Learning materials and recordings", content: <>
      <p>MAT and its tutors retain applicable intellectual property rights in their materials. Unless otherwise agreed, learners may use supplied resources for personal study, but must not commercially redistribute or republish them without permission, subject to legal exceptions. Learners retain rights in their own original work, subject to third-party rights. Recording is not automatic and requires a separate appropriate arrangement; do not make or share unauthorised recordings or screenshots. Access to recordings is subject to a documented release decision, security controls and provider arrangements. Under-18 recording access is unavailable.</p>
    </> },
    { id: "end", title: "Ending an arrangement and remedies", content: <>
      <p>Either party may end ongoing tuition in accordance with the agreed terms and applicable law. MAT may intervene or terminate for serious safety or integrity concerns. Where a service is not delivered with reasonable care and skill, consumers may have rights to repeat performance or a price reduction and other remedies. Nothing excludes liability for fraud, death or personal injury caused by negligence, or any other liability that cannot lawfully be excluded.</p>
    </> },
    { id: "complaints", title: "Complaints and contact", content: <>
      <p>If you are dissatisfied with a lesson, payment, account or conduct, contact <a href="mailto:contact@myacademictutor.com">contact@myacademictutor.com</a> with the booking reference and a brief explanation. We will review the matter and seek a fair resolution. Do not send sensitive documents without arranging a secure method. See our <Link href="/privacy">privacy notice</Link> for data rights and our <Link href="/safeguarding">safeguarding policy</Link> for safety concerns. You retain your statutory rights and access to appropriate external remedies.</p>
    </> },
    { id: "changes", title: "Applicable law and changes", content: <>
      <p>These terms are governed by the law of England and Wales, subject to mandatory consumer protections and jurisdiction rights that apply where you live. Changes will not retrospectively remove existing contractual or statutory rights. Material changes to ongoing agreements must be communicated appropriately and agreed where required.</p>
    </> },
  ]} />;
}
