//
//  Drivers.swift
//  FanF1App
//
//  Created by Beatriz Enríquez on 23/02/26.
//

import Foundation

struct Drivers:  Codable, Identifiable {
     
    var id: Int { driverNumber }
    
    let meetingKey, sessionKey, driverNumber: Int
    let broadcastName, fullName, nameAcronym, teamName: String
    let teamColour, firstName, lastName: String
    let headshotURL: String?
    let countryCode: String
    
    enum CodingKeys: String, CodingKey {
        case meetingKey = "meeting_key"
        case sessionKey = "session_key"
        case driverNumber = "driver_number"
        case broadcastName = "broadcast_name"
        case fullName = "full_name"
        case nameAcronym = "name_acronym"
        case teamName = "team_name"
        case teamColour = "team_colour"
        case firstName = "first_name"
        case lastName = "last_name"
        case headshotURL = "headshot_url"
        case countryCode = "country_code"
    }
}
