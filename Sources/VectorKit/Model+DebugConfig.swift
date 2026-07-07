//
//  Model+DebugConfig.swift
//  ToolKit
//
//  Created by Dave Coleman on 12/7/2025.
//

import ColourTools
import SwiftUI

public struct PathDebugConfig {
  public let lineStyle: LineStyle
  public let fillColour: RGBColour
  public let labelFontSize: CGFloat

  public init(
    lineStyle: LineStyle = .init(colour: .brown, lineWidth: 1.0),
    fillColour: RGBColour = .orange,
    labelFontSize: CGFloat = 11,
  ) {
    self.lineStyle = lineStyle
    self.fillColour = fillColour
    self.labelFontSize = labelFontSize
  }
}

extension PathDebugConfig {
//  public struct LineStyle {
////    public let fillColour: RGBColour
////    public let strokeColour: RGBColour
//    public let colour: RGBColour
//    public let lineWidth: CGFloat
//
//    public init(
//      colour: RGBColour = .brown,
////      fillColour: RGBColour = .green,
////      strokeColour: RGBColour = .cyan,
//      lineWidth: CGFloat = 1,
//    ) {
//      self.colour = colour
////      self.fillColour = fillColour
////      self.strokeColour = strokeColour
//      self.lineWidth = lineWidth
//    }
//  }
}
