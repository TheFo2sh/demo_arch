namespace M1Spec;

/**
 * An enterprise pattern language the project uses: only where its patterns are - they live in that
 * repository, not in this one. Which catalog technologies its patterns use is kept in M1Spec.
 */
model PatternLanguageLink {
  id: string;
  name?: string;
  repository: string;
}
