//
//  LineStyle.swift
//  VectorKit
//
//  Created by Dave Coleman on 7/7/2026.
//

import ColourTools

public struct LineStyle: Codable, Sendable, Equatable, Hashable, ColourStylable {
  public var colourStyle: ColourStyle
  public var lineWidth: Double
  public var dashes: Int
  public var dashGap: Double?
  public var dashPhase: Double?

  public init(
    colourStyle: ColourStyle,
    lineWidth: Double,
    dashes: Int? = nil,
    dashGap: Double? = nil,
    dashPhase: Double? = nil,
  ) {
    self.colourStyle = colourStyle
    self.lineWidth = lineWidth
    self.dashes = dashes ?? 0
    self.dashGap = dashGap
    self.dashPhase = dashPhase
  }

  public init(
    colour: RGBColour = .green,
    lineWidth: Double,
    dashes: Int? = nil,
    dashGap: Double? = nil,
    dashPhase: Double? = nil,
  ) {
    self.init(
      colourStyle: .solid(.rgb(colour)),
      lineWidth: lineWidth,
      dashes: dashes,
      dashGap: dashGap,
      dashPhase: dashPhase,
    )
  }
}

extension LineStyle {
  public static var example: Self {
    .init(
      colour: .green,
      lineWidth: 3.0,
    )
  }
}
