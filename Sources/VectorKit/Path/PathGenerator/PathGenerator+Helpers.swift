//
//  Generator+Helpers.swift
//  ToolKit
//
//  Created by Dave Coleman on 4/2/2026.
//

import SwiftUI

extension PathGenerator {
  /// This replaces existing points
  public mutating func updatePoints(_ newPoints: [CGPoint]) {
    points = newPoints
  }
  public mutating func resetPoints() {
    points.removeAll()
  }

  /// Private overload that allows passing in a stamper
  package mutating func processPath(
    with interpolation: CurveInterpolation,
    stamper: Stamper,
    path: inout Path
  ) {
    guard !points.isEmpty else { return }

    switch interpolation {
      case .linear:
        processLinear(shouldDropFirst: true, path: &path, stamped: stamper)

      case .cubic(let config):
        processCubic(
          tension: config.tension,
          path: &path,
          stamped: stamper
        )

      case .quadratic(let config):
        processQuadratic(
          midpoint: config.midpoint,
          cornerBias: config.cornerBias,
          path: &path,
          stamped: stamper
        )

      case .catmullRom(let config):
        catmullRomAlt02(
          variant: config.variant,
          tension: config.tension,
          closed: false,
          samples: config.samples,
          path: &path,
          stamped: stamper
        )

    }
    //    return path
  }
}
