//
//  ReaderZoomMathTests.swift
//  SCO-OSXCursorTests
//
//  Tests for the Panels-style zoom/pager math: pinch-anchored zooming (the
//  content under the fingers stays under the fingers), rubber-band scale
//  limits, settle clamping, pan bounds, and the interactive pager's
//  commit-vs-bounce decision.
//

import CoreGraphics
import SwiftUI
import Testing

@testable import SCO_OSXCursor

struct ReaderZoomMathTests {

    // MARK: - Anchored zoom

    /// The invariant that makes zoom feel like Panels: the content point under
    /// the pinch stays fixed on screen as the scale changes.
    @Test func pinchPointStaysFixedWhileZoomingIn() {
        let viewSize = CGSize(width: 800, height: 1200)
        // Pinch in the lower-right area (like zooming the crate on page 3)
        let anchor = ReaderZoomMath.anchorPoint(
            startAnchor: UnitPoint(x: 0.8, y: 0.7), viewSize: viewSize)

        let fromScale: CGFloat = 1.0
        let committed = CGSize.zero
        let toScale: CGFloat = 2.5
        let offset = ReaderZoomMath.anchoredOffset(
            anchor: anchor, fromScale: fromScale, toScale: toScale, committedOffset: committed)

        // Content point that was under the anchor before the pinch…
        let cx = (anchor.x - committed.width) / fromScale
        let cy = (anchor.y - committed.height) / fromScale
        // …must still project to the anchor afterward
        #expect(abs(cx * toScale + offset.width - anchor.x) < 0.001)
        #expect(abs(cy * toScale + offset.height - anchor.y) < 0.001)
    }

    @Test func centerPinchFromFitStaysCentered() {
        let viewSize = CGSize(width: 800, height: 1200)
        let anchor = ReaderZoomMath.anchorPoint(startAnchor: .center, viewSize: viewSize)
        let offset = ReaderZoomMath.anchoredOffset(
            anchor: anchor, fromScale: 1, toScale: 3, committedOffset: .zero)
        #expect(abs(offset.width) < 0.001)
        #expect(abs(offset.height) < 0.001)
    }

    /// A second pinch at a different spot, starting from an already-zoomed
    /// committed state, keeps ITS pinch point fixed too.
    @Test func sequentialPinchesEachKeepTheirAnchorFixed() {
        let viewSize = CGSize(width: 800, height: 1200)

        // First pinch: 1x → 2x anchored top-left-ish
        let anchorA = ReaderZoomMath.anchorPoint(
            startAnchor: UnitPoint(x: 0.25, y: 0.2), viewSize: viewSize)
        let offsetA = ReaderZoomMath.anchoredOffset(
            anchor: anchorA, fromScale: 1, toScale: 2, committedOffset: .zero)

        // Second pinch: 2x → 3.5x anchored bottom-right-ish
        let anchorB = ReaderZoomMath.anchorPoint(
            startAnchor: UnitPoint(x: 0.9, y: 0.85), viewSize: viewSize)
        let offsetB = ReaderZoomMath.anchoredOffset(
            anchor: anchorB, fromScale: 2, toScale: 3.5, committedOffset: offsetA)

        let cx = (anchorB.x - offsetA.width) / 2
        let cy = (anchorB.y - offsetA.height) / 2
        #expect(abs(cx * 3.5 + offsetB.width - anchorB.x) < 0.001)
        #expect(abs(cy * 3.5 + offsetB.height - anchorB.y) < 0.001)
    }

    @Test func anchorPointConvertsUnitPointToCenterOriginCoordinates() {
        let viewSize = CGSize(width: 1000, height: 600)
        let center = ReaderZoomMath.anchorPoint(startAnchor: .center, viewSize: viewSize)
        #expect(center == .zero)
        let topLeading = ReaderZoomMath.anchorPoint(startAnchor: .topLeading, viewSize: viewSize)
        #expect(topLeading == CGPoint(x: -500, y: -300))
    }

    // MARK: - Double-tap zoom

    /// Double tap on a spot: that spot's art must end up under the finger,
    /// exactly like a pinch anchored there.
    @Test func doubleTappedSpotStaysUnderTheFinger() {
        let viewSize = CGSize(width: 800, height: 1200)
        // A panel left of centre, two thirds down — well inside the pan bounds
        // at 2.5×, so no clamping interferes
        let tap = CGPoint(x: 360, y: 700)
        let scale = ReaderZoomMath.doubleTapScale
        let offset = ReaderZoomMath.tapZoomOffset(
            viewPoint: tap, viewSize: viewSize, toScale: scale)

        let anchor = ReaderZoomMath.anchorPoint(viewPoint: tap, viewSize: viewSize)
        // Content point under the tap at fit scale…
        let cx = anchor.x
        let cy = anchor.y
        // …still projects to the tap after zooming
        #expect(abs(cx * scale + offset.width - anchor.x) < 0.001)
        #expect(abs(cy * scale + offset.height - anchor.y) < 0.001)
    }

    @Test func doubleTapAtTheCentreStaysCentred() {
        let viewSize = CGSize(width: 800, height: 1200)
        let offset = ReaderZoomMath.tapZoomOffset(
            viewPoint: CGPoint(x: 400, y: 600), viewSize: viewSize, toScale: 2.5)
        #expect(abs(offset.width) < 0.001)
        #expect(abs(offset.height) < 0.001)
    }

    /// A tap in the very corner lands exactly on the pan limit: the corner is
    /// as far as the page can travel, so the spot is shown without pulling
    /// blank space in beside it.
    @Test func doubleTapInTheCornerLandsExactlyAtThePanLimit() {
        let viewSize = CGSize(width: 800, height: 1200)
        let scale: CGFloat = 2.5
        let maxX = (scale - 1) * viewSize.width / 2
        let maxY = (scale - 1) * viewSize.height / 2

        let topLeft = ReaderZoomMath.tapZoomOffset(
            viewPoint: .zero, viewSize: viewSize, toScale: scale)
        #expect(abs(topLeft.width - maxX) < 0.001)
        #expect(abs(topLeft.height - maxY) < 0.001)

        let bottomRight = ReaderZoomMath.tapZoomOffset(
            viewPoint: CGPoint(x: viewSize.width, y: viewSize.height), viewSize: viewSize,
            toScale: scale)
        #expect(abs(bottomRight.width + maxX) < 0.001)
        #expect(abs(bottomRight.height + maxY) < 0.001)
    }

    /// Wherever the tap lands, the page never ends up pannable-out-of-bounds.
    @Test func doubleTapOffsetAlwaysStaysInsideThePanBounds() {
        let viewSize = CGSize(width: 800, height: 1200)
        let scale = ReaderZoomMath.doubleTapScale
        let maxX = (scale - 1) * viewSize.width / 2
        let maxY = (scale - 1) * viewSize.height / 2

        for fx in stride(from: 0.0, through: 1.0, by: 0.1) {
            for fy in stride(from: 0.0, through: 1.0, by: 0.1) {
                let offset = ReaderZoomMath.tapZoomOffset(
                    viewPoint: CGPoint(
                        x: CGFloat(fx) * viewSize.width, y: CGFloat(fy) * viewSize.height),
                    viewSize: viewSize,
                    toScale: scale
                )
                #expect(abs(offset.width) <= maxX + 0.001)
                #expect(abs(offset.height) <= maxY + 0.001)
            }
        }
    }

    /// Zooming in on a spot while already zoomed (remembered book zoom) keeps
    /// that spot fixed too.
    @Test func doubleTapFromAnAlreadyZoomedStateKeepsItsSpot() {
        let viewSize = CGSize(width: 800, height: 1200)
        let fromScale: CGFloat = 1.5
        let committed = CGSize(width: 60, height: -40)
        let tap = CGPoint(x: 420, y: 640)
        let toScale: CGFloat = 2.5

        let offset = ReaderZoomMath.tapZoomOffset(
            viewPoint: tap, viewSize: viewSize, fromScale: fromScale, toScale: toScale,
            committedOffset: committed)

        let anchor = ReaderZoomMath.anchorPoint(viewPoint: tap, viewSize: viewSize)
        let cx = (anchor.x - committed.width) / fromScale
        let cy = (anchor.y - committed.height) / fromScale
        #expect(abs(cx * toScale + offset.width - anchor.x) < 0.001)
        #expect(abs(cy * toScale + offset.height - anchor.y) < 0.001)
    }

    @Test func doubleTapScaleIsInsideThePinchLimits() {
        #expect(ReaderZoomMath.doubleTapScale > ReaderZoomMath.snapToFitBelow)
        #expect(ReaderZoomMath.doubleTapScale < ReaderZoomMath.maxScale)
        // A double tap settles as-is — it never springs back to fit
        #expect(ReaderZoomMath.settledScale(ReaderZoomMath.doubleTapScale) == ReaderZoomMath.doubleTapScale)
    }

    @Test func viewPointAnchorMatchesTheEquivalentUnitPoint() {
        let viewSize = CGSize(width: 1000, height: 600)
        let fromUnit = ReaderZoomMath.anchorPoint(
            startAnchor: UnitPoint(x: 0.25, y: 0.75), viewSize: viewSize)
        let fromPoint = ReaderZoomMath.anchorPoint(
            viewPoint: CGPoint(x: 250, y: 450), viewSize: viewSize)
        #expect(fromUnit == fromPoint)
    }

    // MARK: - Rubber band + settle

    @Test func rubberBandIsIdentityInsideLimits() {
        #expect(ReaderZoomMath.rubberBandScale(1.0) == 1.0)
        #expect(ReaderZoomMath.rubberBandScale(2.5) == 2.5)
        #expect(ReaderZoomMath.rubberBandScale(4.0) == 4.0)
    }

    @Test func rubberBandSoftensBeyondLimitsButStaysMonotonic() {
        // Below fit: still moves (under-zoom is visible mid-gesture) but less than raw
        let under = ReaderZoomMath.rubberBandScale(0.5)
        #expect(under < 1.0)
        #expect(under > 0.5)
        // Above max: exceeds the max but by less than the raw overshoot
        let over = ReaderZoomMath.rubberBandScale(6.0)
        #expect(over > 4.0)
        #expect(over < 6.0)
        // Monotonic through the boundary
        #expect(ReaderZoomMath.rubberBandScale(0.4) < ReaderZoomMath.rubberBandScale(0.6))
        #expect(ReaderZoomMath.rubberBandScale(4.5) < ReaderZoomMath.rubberBandScale(5.5))
    }

    @Test func settledScaleClampsAndSnapsToFit() {
        #expect(ReaderZoomMath.settledScale(0.6) == 1.0)  // under-zoom springs back to fit
        #expect(ReaderZoomMath.settledScale(1.01) == 1.0)  // near-fit snaps to fit
        #expect(ReaderZoomMath.settledScale(2.2) == 2.2)  // in-range passes through
        #expect(ReaderZoomMath.settledScale(7.0) == 4.0)  // overshoot clamps to max
    }

    // MARK: - Pan clamping

    @Test func clampedOffsetIsZeroAtFitScale() {
        let clamped = ReaderZoomMath.clampedOffset(
            CGSize(width: 300, height: -200), viewSize: CGSize(width: 800, height: 600), scale: 1.0)
        #expect(clamped == .zero)
    }

    @Test func clampedOffsetBoundsScaleWithZoom() {
        let viewSize = CGSize(width: 800, height: 600)
        // At 2x the content half-overhang is (2-1)*size/2
        let clamped = ReaderZoomMath.clampedOffset(
            CGSize(width: 9999, height: -9999), viewSize: viewSize, scale: 2.0)
        #expect(clamped.width == 400)
        #expect(clamped.height == -300)
        // In-bounds offsets pass through
        let inBounds = ReaderZoomMath.clampedOffset(
            CGSize(width: 100, height: 50), viewSize: viewSize, scale: 2.0)
        #expect(inBounds == CGSize(width: 100, height: 50))
    }

    // MARK: - Pager settle decision

    @Test func smallDragBouncesBack() {
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -50, predictedDragX: -60, viewportWidth: 800) == 0)
        #expect(ReaderZoomMath.pagerSettleStep(dragX: 30, predictedDragX: 35, viewportWidth: 800) == 0)
        // Just under the 15% position threshold with no fling → still a bounce
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -115, predictedDragX: -130, viewportWidth: 800) == 0)
    }

    @Test func dragPastThresholdCommits() {
        // Light feel: 15% of the viewport is enough.
        // Finger left (dx<0) advances to the visual-right page
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -125, predictedDragX: -125, viewportWidth: 800) == +1)
        // Finger right goes to the visual-left page
        #expect(ReaderZoomMath.pagerSettleStep(dragX: 125, predictedDragX: 125, viewportWidth: 800) == -1)
        // Big deliberate drags obviously still commit
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -250, predictedDragX: -250, viewportWidth: 800) == +1)
    }

    @Test func fastFlingCommitsEvenWithShortDrag() {
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -60, predictedDragX: -500, viewportWidth: 800) == +1)
        #expect(ReaderZoomMath.pagerSettleStep(dragX: 60, predictedDragX: 500, viewportWidth: 800) == -1)
        // A gentle flick — 25% predicted travel — is enough
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -40, predictedDragX: -210, viewportWidth: 800) == +1)
    }

    @Test func flingOpposingTheDragDoesNotCommit() {
        // Predicted travel disagrees with the actual drag direction → bounce
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -60, predictedDragX: 500, viewportWidth: 800) == 0)
    }

    @Test func zeroWidthViewportNeverCommits() {
        #expect(ReaderZoomMath.pagerSettleStep(dragX: -250, predictedDragX: -500, viewportWidth: 0) == 0)
    }

    // MARK: - Chained strokes (position-aware settle)

    @Test func stripParkedPastHalfwayCommitsByPosition() {
        // Earlier strokes carried the strip to -450 of 800; a tiny final
        // nudge still lands the page that's already mostly on screen
        #expect(
            ReaderZoomMath.pagerSettleStep(
                dragX: -30, predictedDragX: -35, viewportWidth: 800, positionX: -450) == +1)
        #expect(
            ReaderZoomMath.pagerSettleStep(
                dragX: 30, predictedDragX: 35, viewportWidth: 800, positionX: 450) == -1)
    }

    @Test func pullBackTowardRestDoesNotCommitOutward() {
        // Strip is out at -300 (next page half-visible); a stroke back toward
        // rest must settle back to the current page, not fire a turn
        #expect(
            ReaderZoomMath.pagerSettleStep(
                dragX: 150, predictedDragX: 160, viewportWidth: 800, positionX: -300) == 0)
    }

    @Test func outwardFlingFromParkedPositionCommits() {
        // Parked at -350 with a modest outward fling — momentum carries it past halfway
        #expect(
            ReaderZoomMath.pagerSettleStep(
                dragX: -60, predictedDragX: -260, viewportWidth: 800, positionX: -350) == +1)
    }
}
