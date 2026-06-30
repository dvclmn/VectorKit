//
//  Interpolation+Cubic.swift
//  VectorKit
//
//  Created by Dave Coleman on 30/6/2026.
//

import Foundation

extension CurveInterpolation {
  
  public struct CubicSettings: Sendable, Equatable, Codable, Hashable {
    public var tension: CGFloat
    
    public init(tension: CGFloat = 0) {
      self.tension = tension
    }
  }
}

extension CurveInterpolation.CubicSettings: ExpressibleByFloatLiteral {
  public init(floatLiteral value: FloatLiteralType) {
    self.init(tension: value)
  }
}
