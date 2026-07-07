//
//  PointStyle.swift
//  ToolKit
//
//  Created by Dave Coleman on 25/1/2026.
//

import ColourTools
import Foundation

public struct PointStyle: Sendable, Codable, Equatable, Hashable {
  public var shape: PointShape
  public var radius: Double
  public var colourMix: ColourMix
  public var colours: [RGBColour]

  public init(
    shape: PointShape = .circle,
    radius: Double = 9.0,
    colourMix: ColourMix,
  ) {
    self.shape = shape
    self.radius = radius
    self.colourMix = colourMix
  }

  public init(
    shape: PointShape = .circle,
    radius: Double = 9.0,
    colour: RGBColour,
    colourSecondary: RGBColour? = .purple,
    colourMixStrength: Double = 3.5,
  ) {
    self.shape = shape
    self.radius = radius
    self.colourMix = .init(
      primary: colour,
      secondary: colourSecondary,
      strength: colourMixStrength
    )
  }
}

extension PointStyle {
  public var baseColour: RGBColour { colourMix.primary }
  
  public static var example: Self {
    .init(
      shape: .circle,
      radius: 3.0,
      colour: .purple,
      colourSecondary: .orange,
    )
  }
}
