//
//  CurveInterpolation.swift
//  BaseHelpers
//
//  Created by Dave Coleman on 27/1/2026.
//

//import CasePaths
//import EnumMacros
//import CoreTools
//import ViewTools
//import BaseTools
import SwiftUI

public enum CurveInterpolation: Sendable, Equatable, Codable, Hashable {

  //  public static let allCases: [Self] = [
  //    .linear,
  //    .cubic(),
  //    .quadratic(),
  //    .catmullRom()
  //  ]

  case linear
  case cubic(Cubic = .init())
  case quadratic(Quadratic = .init())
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
    //    public var displayName: String { rawValue.capitalized }
    public var name: String {
      switch self {
        case .linear, .cubic, .quadratic: rawValue.capitalized
        case .catmullRom: "Catmull-Rom"
        
      }
    }
  }
}

// MARK: - Interpolation types
extension CurveInterpolation {

  public struct Cubic: Sendable, Equatable, Codable, Hashable {
    public var tension: CGFloat

    public init(tension: CGFloat = 0) {
      self.tension = tension
    }
  }

  public struct Quadratic: Sendable, Equatable, Codable, Hashable {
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
