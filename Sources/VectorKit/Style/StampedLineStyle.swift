//
//  StampedLineStyle.swift
//  VectorKit
//
//  Created by Dave Coleman on 15/7/2026.
//

import ColourTools

public struct StampedLineStyle: Codable, Sendable, Equatable, Hashable, ColourStylable {
  public var stamping: PointStyle
  public var colourStyle: ColourStyle
  public var lineWidth: Double
  
  public init(
    stamping: PointStyle,
    colourStyle: ColourStyle,
    lineWidth: Double,
  ) {
    self.stamping = stamping
    self.colourStyle = colourStyle
    self.lineWidth = lineWidth
  }
  
  public init(
    stamping: PointStyle,
    colour: RGBColour = .green,
    lineWidth: Double,
  ) {
    self.init(
      stamping: stamping,
      colourStyle: .solid(.rgb(colour)),
      lineWidth: lineWidth,
    )
  }
}

extension StampedLineStyle {
  public static let example = StampedLineStyle(
    stamping: .example,
    colourStyle: .gradient([.orange, .indigo]),
    lineWidth: 4.0
  )
}
