//
//  LineStyle.swift
//  VectorKit
//
//  Created by Dave Coleman on 7/7/2026.
//

//public struct LineStyle: Sendable, Codable, Equatable, Hashable {
//  public var lineWidth: Double
//}

import ColourTools

public struct LineStyle: Codable, Sendable, Equatable, Hashable, ColourStylable {
  public var style: ColourStyle
//  public var colours: [RGBColour]
  public var lineWidth: Double
  public var dashes: Int
  public var dashGap: Double?
  public var dashPhase: Double?
  //  public var colourMix: ColourMix

  public init(
    style: ColourStyle,
//    colours: [RGBColour],
    lineWidth: Double,
    dashes: Int? = nil,
    dashGap: Double? = nil,
    dashPhase: Double? = nil,
  ) {
    self.style = style
//    self.colours = colours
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
      style: .solid(.rgb(colour)),
//      colours: [colour],
      lineWidth: lineWidth,
      dashes: dashes,
      dashGap: dashGap,
      dashPhase: dashPhase,
    )
  }
}

extension LineStyle {
//  public var baseColour: RGBColour? { colours.first }
  public static var example: Self {
    .init(
      colour: .green,
      //      colourSecondary: .brown,
      lineWidth: 3.0,
    )
  }
}
