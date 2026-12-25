import type { Metadata } from "next";
import Link from "next/link";
import MatPolicyPage from "@/components/MatPolicyPage";

export const metadata: Metadata = { title: "Safeguarding and learner safety", description: "Our approach to respectful tutoring, professional boundaries and protecting children and adults who use MAT." };

export default function Page() {
  return <MatPolicyPage title="Safeguarding and learner safety" description="Our approach to respectful tutoring, professional boundaries and protecting children and adults who use MAT." sections={[
    { id: "eligibility", title: "Current eligibility", content: <>
      <p>Personalised tutoring is currently limited to learners aged 18 or over. We are not currently accepting tutoring bookings or opening learning accounts for under-18 students. Public resources may cover school-level topics. Parents and guardians can read our <Link href="/parent-enquiries">parent information page</Link>; an expression of interest is not a booking or approval to start lessons.</p>
    </> },
    { id: "commitment", title: "Safety and professional conduct", content: <>
      <p>Everyone using MAT should be treated with dignity and respect. Harassment, bullying, discrimination, sexual misconduct, exploitation, intimidation and inappropriate requests are unacceptable. Tutors must maintain professional boundaries, use approved communication arrangements and respect learner privacy. Learners may stop a session if they feel unsafe.</p>
    </> },
    { id: "children", title: "Requirements before child tuition opens", content: <>
      <p>Before accepting children, MAT must appoint and train a safeguarding lead and deputy, establish reporting arrangements, complete the relevant risk and privacy assessments, and verify the suitability of tutors. We will assess role-appropriate background and barred-list checks where legally eligible, overseas checks where relevant, identity, qualifications, references and safeguarding training. A completed register is not by itself approval to teach.</p><p>Parent or guardian responsibility and agreements must be verified before a child can be matched to a suitable tutor. Access and eligibility controls must be tested. Child tuition will remain unavailable until these arrangements are approved. Our public learning pages may also be accessed by children, so child privacy and the risks of public website access must be assessed separately from admission to paid tutoring.</p>
    </> },
    { id: "online", title: "Online teaching boundaries", content: <>
      <p>For future child tutoring, sessions must use approved meeting arrangements. Personal social media contact, secret communication, unauthorised meetings, sharing of private contact details and unauthorised recordings or screenshots are not permitted. Parents or guardians must receive appropriate booking information and a route to raise concerns. Recording is separate from permission to teach; under-18 recording access is currently unavailable.</p>
    </> },
    { id: "report", title: "How to report a concern", content: <>
      <p>If something involving MAT makes you feel unsafe, stop the interaction and seek help. Contact <a href="mailto:contact@myacademictutor.com">contact@myacademictutor.com</a> with a brief description and request a secure way to share necessary details. Do not send sensitive child records or evidence in an initial email. This inbox is not an emergency service. Younger visitors can read our <Link href="/child-privacy">privacy information for younger learners</Link> and seek help from a trusted adult.</p><p>If anyone is in immediate danger in the UK, call 999. For non-emergency child protection concerns, contact local authority children’s services or the police; outside the UK use local safeguarding and emergency services. Concerns about MAT staff can also be raised directly with appropriate external authorities. In England, contact the relevant local authority for advice about allegations involving someone working with children. See <a href="https://www.gov.uk/report-child-abuse">government guidance on reporting child abuse</a>.</p>
    </> },
    { id: "response", title: "Responding to concerns", content: <>
      <p>Concerns should be taken seriously and handled sensitively. Relevant details should be recorded securely, shared only as necessary, and referred to appropriate authorities when required. Tutors should not investigate suspected abuse themselves, promise secrecy, or confront someone alleged to have caused harm. MAT may suspend access or teaching arrangements to protect learners while a concern is reviewed. Safety takes priority over commercial considerations.</p>
    </> },
    { id: "review", title: "Review and accountability", content: <>
      <p>We will review safeguarding arrangements as services develop and after significant incidents or changes in guidance. Our future child-service framework is informed by the <a href="https://www.gov.uk/government/publications/keeping-children-safe-in-out-of-school-settings-code-of-practice">Department for Education’s guidance for out-of-school settings</a>. Read our <Link href="/privacy">privacy notice</Link> for information on personal data.</p>
    </> },
  ]} />;
}
