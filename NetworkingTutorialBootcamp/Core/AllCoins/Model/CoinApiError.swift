//
//  CoinApiError.swift
//  NetworkingTutorialBootcamp
//
//  Created by Hammad Ali on 11/12/2025.
//

import Foundation

enum CoinApiError: Error{
    case invalidData
    case JSONParsingFailure
    case requestFailed(description: String)
    case invalidStatuscode(Statuscode: Int)
    case unknownError(error: Error)
    var customDescription : String{
        switch self {
        case .invalidData: return "Invalid Data"
        case .JSONParsingFailure: return "JSON Parsing Failure"
        case let .requestFailed(description): return "Resquest Failed \(description)"
        case let .invalidStatuscode(Statuscode): return "Invalid StatusCode \(Statuscode)"
        case let .unknownError(error): return "An Unknown Error Occured \(error.localizedDescription)"
        }
    }
    
}
