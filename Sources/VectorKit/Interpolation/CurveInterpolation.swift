//
//  CurveInterpolation.swift
//  ToolKit
//
//  Created by Dave Coleman on 27/1/2026.
//

import SwiftUI

public enum CurveInterpolation: Sendable, Equatable, Codable, Hashable {

  case linear
  case cubic(CubicSettings = .init())
  case quadratic(QuadraticSettings = .init())
  case catmullRom(CatmullRomSettings = .init())

  public var displayName: String {
    switch self {
      case .linear: "Linear"
      case .cubic(let tension): "Cubic (Tension: \(tension))"
      case .quadratic(let quadratic):
        "Quadratic (Midpoint: \(quadratic.midpoint), Corner Bias: \(quadratic.cornerBias))"
      case .catmullRom(let catmullRomSettings): "Catmull-Rom (Tension: \(catmullRomSettings.tension))"
    }
  }
}

// MARK: - Kind
extension CurveInterpolation {
  public enum Kind: String, CaseIterable, Identifiable {
    case linear
    case cubic
    case quadratic
    case catmullRom

    public var id: String { rawValue }
    
    public var displayName: String {
      switch self {
        case .linear, .cubic, .quadratic: rawValue.capitalized
        case .catmullRom: "Catmull-Rom"

      }
    }
  }
}

// MARK: - Interpolation types

/// Defines the interpolation method for creating smooth paths from discrete points
/// Note: See Swift Charts `InterpolationMethod`, possibly helpful
/// https://developer.apple.com/documentation/charts/interpolationmethod
//@MetaEnum
//@CaseDetection
//@CasePathable
//@dynamicMemberLookup
//public enum CurveInterpolation: Sendable, Equatable, Codable, Hashable, Identifiable, CaseIterable {
//  public static let allCases: [CurveInterpolation] = [.linear, .cubic(), .quadratic(), .catmullRom()]
//  case linear
//  case cubic(tension: CGFloat = 0)
//  case quadratic(midpoint: Double = 0.5, cornerBias: Double = 0.5)
//  case catmullRom(
//    CatmullRom.Variant = .centripetal,
//    tension: CGFloat = 0.5,
//    samples: Int = 14
//  )
//
//  public var id: String {
//    switch self {
//      case .linear: "linear"
//      case .cubic: "cubic"
//      case .quadratic: "quadratic"
//      case .catmullRom(let variant, _, _): "catmullRom.\(variant.rawValue)"
//    }
//  }
//  public var name: String {
//    switch self {
//      case .catmullRom: "Catmull-Rom"
//      default: self.meta.name
//    }
//  }
//
//}

//extension CurveInterpolation {
/// Trying out allowing init from a meta enum, for cases with no assoc. values
//  public init?(fromMeta meta: Self.Meta) {
//    switch meta {
//      case .linear: self = .linear
//      case .cubic: self = .cubic
//      case .quadratic: self = .quadratic
//      case .catmullRom: return nil
//    }
//  }
//}
