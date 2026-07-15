//
//  PathGenerator.swift
//  AnimationVisualiser
//
//  Created by Dave Coleman on 17/11/2024.
//

import SwiftUI

public struct PathGenerator {
  public var points: [CGPoint]

  public init(points: [CGPoint] = []) {
    self.points = points
  }
}

// MARK: - Create and return New Path
extension PathGenerator {
  /// Creates a path from a collection of points using the specified interpolation method
  /// - Parameters:
  ///   - points: Array of points to interpolate
  ///   - interpolation: The interpolation method to use
  /// - Returns: A new Path object, or nil if insufficient points
  public mutating func path(
    with interpolation: CurveInterpolation
  ) -> Path {
    var path = Path()
    processPath(with: interpolation, stamper: { _, _, _ in }, path: &path)
    return path
  }

  public mutating func path(
    //    withStyle style: PathStyle
    interpolation: CurveInterpolation = .linear,
    stamped: PointStyle? = nil,
  ) -> Path {
    var path = Path()
    let stamper = makeStampClosure(from: stamped)
    processPath(with: interpolation, stamper: stamper, path: &path)
    return path
  }

  @available(*, deprecated, renamed: "path(interpolation:stamped:)")
  public mutating func path(withStyle style: PathStyle) -> Path {
    path(interpolation: style.interpolation, stamped: style.stamped)
  }
}

// MARK: - Edit Existing Path
extension PathGenerator {
  public mutating func editPath(
    with interpolation: CurveInterpolation,
    path: inout Path,
  ) {
    processPath(with: interpolation, stamper: { _, _, _ in }, path: &path)
  }

  public mutating func editPath(
    withStyle style: PathStyle,
    path: inout Path,
  ) {
    let stamper = makeStampClosure(from: style.stamped)
    processPath(with: style.interpolation, stamper: stamper, path: &path)
  }
}
