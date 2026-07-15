//
//  PointStyle.swift
//  ToolKit
//
//  Created by Dave Coleman on 25/1/2026.
//

import ColourTools
import Foundation

public struct PointStyle: Sendable, Codable, Equatable, Hashable, ColourStylable {
//  public var colours: [RGBColour]
  public var colourStyle: ColourStyle
  public var shape: PointShape
  public var radius: Double
  //  public var colourMix: ColourMix

  public init(
    colourStyle: ColourStyle,
//    colours: [RGBColour],
    shape: PointShape = .circle,
    radius: Double,
  ) {
    self.colourStyle = colourStyle
//    self.colours = colours
    self.shape = shape
    self.radius = radius
    //    self.colourMix = colourMix
  }

  public init(
    colour: RGBColour,
    shape: PointShape = .circle,
    radius: Double,
  ) {
    self.init(colourStyle: .solid(.rgb(colour)), shape: shape, radius: radius)
//    self.init(colours: [colour], shape: shape, radius: radius)
    //    self.colourMix = colourMix
  }

  //  public init(
  //    shape: PointShape = .circle,
  //    radius: Double = 9.0,
  //    colour: RGBColour,
  //    colourSecondary: RGBColour? = .purple,
  //    colourMixStrength: Double = 3.5,
  //  ) {
  //    self.shape = shape
  //    self.radius = radius
  //    self.colourMix = .init(
  //      primary: colour,
  //      secondary: colourSecondary,
  //      strength: colourMixStrength
  //    )
  //  }
}

extension PointStyle {
  
  
  
  //  public var baseColour: RGBColour { colourMix.primary }
//  public var baseColour: RGBColour? { colours.first }

  public static var example: Self {
    .init(
      colour: .purple,
      shape: .circle,
      radius: 3.0,
    )
  }
}
