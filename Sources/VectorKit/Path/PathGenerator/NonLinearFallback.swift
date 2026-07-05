//
//  NonLinearFallback.swift
//  ToolKit
//
//  Created by Dave Coleman on 4/2/2026.
//

import SwiftUI

/// Alternative; consider leaving PathGenerator out of this, and
/// just create a tiny polyline fallback instead
/// ```
/// { path, pts, _ in
///   guard let first = pts.first else { return }
///   path.move(to: first)
///   for p in pts.dropFirst() { path.addLine(to: p) }
/// }
/// ```
package typealias PathFallBack = (inout Path, [CGPoint], inout PathGenerator) -> Void
package struct NonLinearPathFallback {
  let minRequiredPoints: Int
  let fallback: PathFallBack?

  init(
    minRequiredPoints: Int,
    fallback: PathFallBack? = nil,
  ) {
    self.minRequiredPoints = minRequiredPoints
    self.fallback = fallback
  }
}

extension NonLinearPathFallback {
  static var defaultLinear: NonLinearPathFallback {
    NonLinearPathFallback(minRequiredPoints: 4) { path, pts, gen in
      /// Temporarily swap generator points if needed
      let original = gen.points
      gen.points = pts
      defer { gen.points = original }

      /// Use linear processor as the fallback
      gen.processLinear(path: &path)
    }
  }
}

extension PathGenerator {

  /// Prepares a Path for non-linear drawing given current points.
  /// - Returns: true if the caller should return early because the path was
  /// fully handled (0, 1, or 2 points). False means there are 3 or more points
  /// and caller should continue building a non-linear path.
  @discardableResult
  package mutating func preparePathForNonLinearIfNeeded(
    path: inout Path,
    minimumRequiredPoints: Int = 3,
    fallback: NonLinearPathFallback? = nil,
  ) -> Bool {
    let count = points.count
    guard count >= 1 else { return true }  // nothing to draw

    if count == 1 {
      path.move(to: points[0])
      return true
    }

    if count == 2 {
      path.move(to: points[0])
      path.addLine(to: points[1])
      return true
    }

    /// If there are 3+ points but fewer than the minimum for the chosen interpolation,
    /// use fallback if provided, then early-return.
    if count < minimumRequiredPoints {
      // Ensure we start at the first point
      path.move(to: points[0])

      if let fb = fallback?.fallback {
        fb(&path, points, &self)
      } else {
        // Default behaviour if no fallback provided: simple polyline
        for i in 1..<count {
          path.addLine(to: points[i])
        }
      }
      return true
    }

    // 3 or more points: move to first and let caller proceed
    path.move(to: points[0])
    return false
  }
}
