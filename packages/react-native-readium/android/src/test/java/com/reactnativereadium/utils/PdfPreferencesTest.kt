package com.reactnativereadium.utils

import com.margelo.nitro.reactnativereadium.Preferences
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import org.readium.adapter.pdfium.navigator.PdfiumSettings
import org.readium.r2.navigator.preferences.Axis
import org.readium.r2.navigator.preferences.Fit
import org.readium.r2.shared.ExperimentalReadiumApi
import org.readium.r2.shared.publication.LocalizedString
import org.readium.r2.shared.publication.Metadata

/** How a PDF is laid out for the preferences an app passes. */
@OptIn(ExperimentalReadiumApi::class)
class PdfPreferencesTest {
  private fun settings(scroll: Boolean? = null, pageSpacing: Double? = null): PdfiumSettings =
    pdfEngineProvider().computeSettings(
      Metadata(localizedTitle = LocalizedString("A PDF")),
      nitroPreferencesToPdf(preferences(scroll, pageSpacing))
    )

  @Test
  fun `scrolls vertically, fitted to width, by default`() {
    val settings = settings()
    assertTrue(settings.scroll)
    assertEquals(Axis.VERTICAL, settings.scrollAxis)
    assertEquals(Fit.WIDTH, settings.fit)
  }

  @Test
  fun `keeps scrolling when only other preferences are set`() {
    assertTrue(settings(pageSpacing = 8.0).scroll)
  }

  @Test
  fun `shows whole pages when scroll is false`() {
    val settings = settings(scroll = false)
    assertFalse(settings.scroll)
    assertEquals(Fit.CONTAIN, settings.fit)
  }

  private fun preferences(scroll: Boolean?, pageSpacing: Double?) = Preferences(
    backgroundColor = null,
    columnCount = null,
    fontFamily = null,
    fontSize = null,
    fontWeight = null,
    hyphens = null,
    imageFilter = null,
    language = null,
    letterSpacing = null,
    ligatures = null,
    lineHeight = null,
    pageMargins = null,
    paragraphIndent = null,
    paragraphSpacing = null,
    publisherStyles = null,
    readingProgression = null,
    scroll = scroll,
    spread = null,
    textAlign = null,
    textColor = null,
    textNormalization = null,
    theme = null,
    typeScale = null,
    verticalText = null,
    wordSpacing = null,
    fit = null,
    offsetFirstPage = null,
    pageSpacing = pageSpacing,
    scrollAxis = null,
    visibleScrollbar = null
  )
}
