//
//  Interpolation+Quadratic.swift
//  VectorKit
//
//  Created by Dave Coleman on 30/6/2026.
//

import Foundation

extension CurveInterpolation {
  public struct QuadraticSettings: Sendable, Equatable, Codable, Hashable {
    public var midpoint: Double
    public var cornerBias: Double
    
    public init(
      midpoint: Double = 0.5,
      cornerBias: Double = 0.5,
    ) {
      self.midpoint = midpoint
      self.cornerBias = cornerBias
    }
  }
}
