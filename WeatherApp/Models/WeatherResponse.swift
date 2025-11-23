//
//  WeatherResponse.swift
//  WeatherApp
//
//  Created by Ashu Sharma on 23/11/25.
//

import Foundation

struct WeatherResponseModel: Decodable {
    var coord: CoordinateResponse
    var weather: [WeatherResponse]
    var main: MainResponse
    var name: String
    var wind: WindResponse
    
    struct CoordinateResponse: Decodable {
        var lon: Double
        var lat: Double
    }
    
    struct WeatherResponse: Decodable {
        var id: Int
        var main: String
        var description: String
        var icon: String
    }
    
    struct MainResponse: Decodable {
        var temp: Double
        var feels_like: Double
        var pressure: Int
        var temp_min: Double
        var temp_max: Double
        var humidity: Int
        var sea_level: Int
    }
    
    struct WindResponse: Decodable {
        var speed: Double
        var deg: Int
        var gust: Double?
    }
}
