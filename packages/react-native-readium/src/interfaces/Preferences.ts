import type {
  Preferences as SpecPreferences,
  ReaderFontFamily,
} from '../specs';

export type { ReaderFontFamily };

/**
 * How many columns a reflowable publication is laid out in: one, two, or
 * whatever suits the viewport.
 */
export type ReaderColumnCount = 'auto' | 'one' | 'two';

/**
 * How the reader lays out and styles a publication: theme, font size, margins
 * and the rest. Readium's defaults apply to anything left out, and
 * `PublicationReadyEvent.capabilities` says which of these the publication
 * you opened responds to.
 *
 * Every value a preference accepts is a named type — {@link ReaderTheme},
 * {@link ReaderSpread} and so on — so your editor offers them. `fontFamily`
 * is the exception: it takes any family the platform can resolve, with
 * {@link ReaderFontFamily} offered as suggestions.
 */
export interface Preferences
  extends Omit<SpecPreferences, 'fontFamily' | 'columnCount'> {
  /**
   * How many columns a reflowable publication is laid out in.
   *
   * Narrowed here because the view's own definition takes any string. See
   * {@link ReaderColumnCount}.
   */
  columnCount?: ReaderColumnCount;
  /**
   * Any font family the platform can resolve, by name.
   * {@link ReaderFontFamily} lists the ones Readium knows.
   */
  // `string & {}` keeps the suggestions above from being swallowed: a plain
  // `| string` widens the whole union back to `string` and offers nothing.
  fontFamily?: ReaderFontFamily | (string & {});
}
