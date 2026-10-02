//
//  DataModel.swift
//  NightWatch
//
//  Created by MINSU KIM on 10/2/26.
//

import Foundation

class DataModel: NSObject {
    static let nightly: [String] = [
        "Check all windows",
        "Check all doors",
        "Check that the safe is locked",
        "Check the mailbox",
        "Inspect security cameras",
        "Clear ice from sidewalks",
        "Document 'Strange & unusual' occurrences"
    ]
    
    static let weekly: [String] = [
        "Check inside all vacant rooms",
        "Walk the perimeter of property"
    ]
    
    static let monthly: [String] = [
        "Test security alarm",
        "Test motion detectors",
        "Test smoke alarms"
    ]
}
