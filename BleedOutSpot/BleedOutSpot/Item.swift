//
//  Item.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
