//
//  Path+Smooth.swift
//  ToolKit
//
//  Created by Dave Coleman on 17/1/2026.
//

import SwiftUI

extension Array where Element == CGPoint {
  public func createPath(
    //    type: PathStyle = .line,
    interpolation: CurveInterpolation = .linear,
    stamped: PointStyle? = nil,
    shouldDropFirst: Bool = true,
  ) -> Path {
    var builder = PathGenerator(points: self)
    return builder.path(interpolation: interpolation, stamped: stamped)
  }
}
