//
//  Bootle.swift
//  myBar
//
//  Created by Jarrett Melnick on 2/16/26.
//

import Foundation
import SwiftData

@Model
final class Bottle {
    var name: String
    var type: String
    var currentVolume: Double
    var maxVolume: Double
    var unit: String
    var dateAdded: Date
    var isOpen: Bool
    
    init(name: String, type: String, currentVolume: Double, maxVolume: Double, unit: String){
        self.name = name
        self.type = type
        self.currentVolume = currentVolume
        self.maxVolume = maxVolume
        self.unit = unit
        self.dateAdded = Date()
        self.isOpen = true
    }
    
    init(name: String, type: String, currentVolume: Double, maxVolume: Double, unit: String, dateAdded: Date, isOpen: Bool) {
        self.name = name
        self.type = type
        self.currentVolume = currentVolume
        self.maxVolume = maxVolume
        self.unit = unit
        self.dateAdded = dateAdded
        self.isOpen = isOpen
    }
    
}
