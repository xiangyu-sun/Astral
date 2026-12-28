// swiftlint:disable no_direct_standard_out_logs
//
//  AdvancedFeatures.swift
//
//  Astral Examples
//  Advanced astronomical calculations twilight at civil, nautical and astronomical depressions
//

import Astral
import Foundation

// MARK: - Twilight Calculations

func twilightExample() {
  print("=== Twilight Calculations ===")

  let observer = Observer(latitude: 51.5074, longitude: -0.1278, elevation: .double(0)) // London
  let today = Date().components()

  do {
    // Civil twilight (6° depression)
    let civilDawn = try dawn(observer: observer, date: today, depression: .civil)
    let civilDusk = try dusk(observer: observer, date: today, depression: .civil)

    // Nautical twilight (12° depression)
    let nauticalDawn = try dawn(observer: observer, date: today, depression: .nautical)
    let nauticalDusk = try dusk(observer: observer, date: today, depression: .nautical)

    // Astronomical twilight (18° depression)
    let astronomicalDawn = try dawn(observer: observer, date: today, depression: .astronomical)
    let astronomicalDusk = try dusk(observer: observer, date: today, depression: .astronomical)

    print("Civil Twilight:")
    print("  Dawn: \(civilDawn)")
    print("  Dusk: \(civilDusk)")

    print("\nNautical Twilight:")
    print("  Dawn: \(nauticalDawn)")
    print("  Dusk: \(nauticalDusk)")

    print("\nAstronomical Twilight:")
    print("  Dawn: \(astronomicalDawn)")
    print("  Dusk: \(astronomicalDusk)")

  } catch {
    print("Error calculating twilight: \(error)")
  }
}

// MARK: - Run Examples

print("Astral Advanced Features Examples")
print("=================================")

twilightExample()

print("\nAdvanced examples completed!")
