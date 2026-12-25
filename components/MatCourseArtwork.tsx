import Image from "next/image";
import styles from "./MatCourseArtwork.module.css";

const artwork: Record<string, { src: string; alt: string }> = {
  "STAT-UG-101-V2": {
    "src": "/mat/courses/probability-random-variables.svg",
    "alt": "Two fair coin tosses and the probability mass function of the number of heads."
  },
  "STAT-UG-102": {
    "src": "/mat/courses/statistical-inference.svg",
    "alt": "Relative likelihood curve for seven successes in ten Bernoulli trials."
  },
  "DS-UG-101": {
    "src": "/mat/courses/programming-for-data-science.svg",
    "alt": "Python list comprehension doubling each of three values."
  },
  "BIOINF-UG-101": {
    "src": "/mat/courses/molecular-biology-for-bioinformatics.svg",
    "alt": "Coding DNA, messenger RNA codons and three translated amino acids."
  },
  "MEDSTAT-UG-101": {
    "src": "/mat/courses/foundations-of-medical-statistics.svg",
    "alt": "Synthetic diagnostic test table with 80 percent sensitivity and 90 percent specificity."
  }
};

export default function MatCourseArtwork({ code }: { code: string }) {
  if (!Object.prototype.hasOwnProperty.call(artwork, code)) return null;
  const cover = artwork[code];
  return <Image className={styles.cover} src={cover.src} alt={cover.alt} width={800} height={450} unoptimized loading="lazy" decoding="async" />;
}
