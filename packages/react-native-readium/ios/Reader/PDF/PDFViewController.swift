import UIKit
import ReadiumShared
import ReadiumNavigator

class PDFViewController: ReaderViewController {

    /// Retained because `UIGestureRecognizer.delegate` is a weak reference.
    /// Replaced whenever the navigator recreates its `PDFDocumentView`.
    private var scrollEdgeCoordinator: PDFScrollEdgeGestureCoordinator?

    init(
        publication: Publication,
        locator: ReadiumShared.Locator?,
        bookId: String
    ) throws {
        // The navigator derives `displayMode`, `displaysAsBook` and the scale
        // factors from its settings, so the reading layout is expressed here
        // rather than set on the `PDFDocumentView` after the fact.
        //
        // These are defaults rather than initial preferences because each new
        // set of preferences replaces the last, so one that leaves `scroll` out
        // would otherwise switch the reader to pages.
        let defaults = PDFDefaults(
            // One page wide, scaled to fit - i.e. `.singlePageContinuous`.
            fit: .width,
            offsetFirstPage: false,
            scroll: true,
            scrollAxis: .vertical,
            spread: .never
        )

        let navigator = try PDFNavigatorViewController(
            publication: publication,
            initialLocation: locator,
            config: PDFNavigatorViewController.Configuration(
                defaults: defaults
            )
        )

        super.init(
            navigator: navigator,
            publication: publication,
            bookId: bookId
        )

        navigator.delegate = self
    }
}

extension PDFViewController: PDFNavigatorDelegate {

    /// Renders the document edge to edge.
    ///
    /// Left to itself the navigator insets the page by the window's safe area on
    /// iPhone, so the notch cannot cover the content. Here the reader is hosted
    /// inside a React Native view hierarchy that has already accounted for the
    /// safe area, so honouring it again just adds a band of empty space above
    /// the first page.
    func navigatorContentInset(_ navigator: VisualNavigator) -> UIEdgeInsets? {
        .zero
    }

    /// Called by the navigator every time it (re)creates the `PDFDocumentView`,
    /// right after it has applied `PDFPreferences`.
    ///
    /// Display mode, zoom and scale factors all come from those preferences, so
    /// this only carries what has no preference equivalent.
    func navigator(_ navigator: PDFNavigatorViewController, setupPDFView view: PDFDocumentView) {
        guard
            let scrollView = view.subviews.first(where: { $0 is UIScrollView }) as? UIScrollView
        else {
            return
        }

        // Rubber-banding is disabled so the reader stops consuming the drag once
        // it runs out of content. While the scroll view bounces it keeps owning
        // the gesture, which prevents an enclosing sheet from picking it up at
        // the top of the document and being dragged closed.
        scrollView.bounces = false
        scrollView.alwaysBounceVertical = false
        scrollView.alwaysBounceHorizontal = false

        // Stopping the bounce keeps the page still at the top but does not make
        // the scroll view give the gesture up, so the handoff needs this too.
        // Releasing the old coordinator detaches its observer and restores
        // scrolling before the new one attaches.
        scrollEdgeCoordinator = nil
        scrollEdgeCoordinator = PDFScrollEdgeGestureCoordinator(
            scrollView: scrollView,
            observing: view
        )
    }
}
