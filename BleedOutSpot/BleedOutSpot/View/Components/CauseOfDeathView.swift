//
//  CauseOfDeathView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/29/26.
//

import SwiftUI
import ModelPaints

struct CauseOfDeathView: View {
    let cause: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(.causeOfDeath)
                .font(.caption)
                .tracking(2)
                .foregroundStyle(Color.tallarnSand)

            Text(cause)
                .font(.title3)
                .italic()
                .foregroundStyle(Color.screamingSkull)
        }
    }
}
