//
//  DriversDetail.swift
//  FanF1App
//
//  Created by Beatriz Enríquez on 23/02/26.
//

import Foundation

struct DriversDetail: Codable {
    let broadcastName: String
    let driverNumber: Int
    let firstName, fullName: String
    let headshotURL: String
    let lastName: String
    let meetingKey: Int
    let nameAcronym: String
    let sessionKey: Int
    let teamColour, teamName: String
    
    enum CodingKeys: String, CodingKey {
        case broadcastName = "broadcast_name"
        case driverNumber = "driver_number"
        case firstName = "first_name"
        case fullName = "full_name"
        case headshotURL = "headshot_url"
        case lastName = "last_name"
        case meetingKey = "meeting_key"
        case nameAcronym = "name_acronym"
        case sessionKey = "session_key"
        case teamColour = "team_colour"
        case teamName = "team_name"
    }
}
