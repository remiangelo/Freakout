//
//  FreakOutWidgetBundle.swift
//  FreakOutWidget
//

import WidgetKit
import SwiftUI

@main
struct FreakOutWidgetBundle: WidgetBundle {
    var body: some Widget {
        CircularStressWidget()
        RectangularSummaryWidget()
        InlineMoodWidget()
        MediumOverviewWidget()
        LargeChartWidget()
    }
}
