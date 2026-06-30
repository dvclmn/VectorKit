//
//  Interpolation+CatmullRom.swift
//  VectorKit
//
//  Created by Dave Coleman on 30/6/2026.
//

import Foundation

extension CurveInterpolation {
  
  public struct CatmullRomSettings: Sendable, Equatable, Codable, Hashable {
    public var variant: CatmullRom.Variant
    public var tension: CGFloat
    public var samples: Int

    public init(
      variant: CatmullRom.Variant = .centripetal,
      tension: CGFloat = 0.5,
      samples: Int = 14,
    ) {
      self.variant = variant
      self.tension = tension
      self.samples = samples
    }
  }
}
