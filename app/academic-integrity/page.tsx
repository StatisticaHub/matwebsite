import type { Metadata } from "next";
import Link from "next/link";
import MatPolicyPage from "@/components/MatPolicyPage";

export const metadata: Metadata = { title: "Academic integrity", description: "Independent learning, responsible research and honest academic practice across all six MAT disciplines." };

export default function Page() {
  return <MatPolicyPage title="Academic integrity" description="Independent learning, responsible research and honest academic practice across all six MAT disciplines." sections={[
    { id: "purpose", title: "Our commitment", content: <>
      <p>My Academic Tutor (MAT) provides teaching and academic guidance to help learners develop their own knowledge, reasoning and practical skills. We respect institutional assessment rules and expect students and tutors to act honestly. This policy applies to tuition, coding, research-methods support, feedback and learning materials.</p>
    </> },
    { id: "permitted", title: "What we can support", content: <>
      <ul><li>Explaining concepts, mathematical derivations, statistical assumptions and biological principles.</li><li>Working through tutor-created or permitted practice questions and teaching programming, analysis and reproducible workflows.</li><li>Discussing research design, methods, interpretation, limitations, referencing and responsible use of software.</li><li>Giving formative feedback on work the learner has produced, where the institution permits this.</li></ul><p>Teaching should leave the learner able to explain and reproduce the work independently.</p>
    </> },
    { id: "prohibited", title: "What we do not provide", content: <>
      <ul><li>Completing or substantially rewriting assessed assignments, dissertations, reports, examinations or coursework for submission as another person’s work.</li><li>Providing answers during a live assessment, impersonating a learner, accessing assessment accounts or bypassing examination restrictions.</li><li>Fabricating or falsifying data, results, references, code provenance or research evidence; manipulating analysis to obtain a predetermined finding.</li><li>Concealing unauthorised assistance, plagiarism or prohibited AI use.</li></ul><p>We do not offer commercial cheating services. The same restrictions apply whether support is paid or free.</p>
    </> },
    { id: "research", title: "Research and data responsibilities", content: <>
      <p>Bring only data and materials you are authorised to share. Do not upload identifiable patient records, confidential research datasets, restricted examination materials or third-party personal information without appropriate authority and an agreed secure process. Use synthetic, de-identified or permitted examples wherever possible. Research advice is educational; students remain responsible for ethics approval, data governance, methodology and their own submissions.</p>
    </> },
    { id: "technology", title: "Software, AI and attribution", content: <>
      <p>Follow your institution’s rules on collaboration, code reuse, citation and generative AI. A tool’s availability does not make its use permissible. Tutors should distinguish worked teaching examples from assessed submissions, explain limitations, and encourage proper acknowledgement of assistance where required. Do not enter confidential or personal information into unapproved external tools.</p>
    </> },
    { id: "concerns", title: "When integrity concerns arise", content: <>
      <p>Tutors may pause or decline a request that appears to conflict with assessment rules and offer a legitimate learning alternative. MAT will review concerns fairly and may restrict services where necessary, subject to the agreed terms and statutory rights. Ask your tutor or contact <a href="mailto:contact@myacademictutor.com">contact@myacademictutor.com</a> if you are unsure about permitted support. See our <Link href="/terms">terms of service</Link>.</p>
    </> },
  ]} />;
}
