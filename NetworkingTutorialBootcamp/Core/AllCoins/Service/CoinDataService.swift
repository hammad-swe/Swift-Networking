//
//  CoinDataService.swift
//  NetworkingTutorialBootcamp
//
//  Created by Hammad Ali on 10/12/2025.
//

import Foundation

class CoinDataService {
    func fetchCoin(coin : String, completion: @escaping(Double) -> Void ) {
       let urlString = "https://api.coingecko.com/api/v3/simple/price?ids=\(coin)&vs_currencies=pkr"
        guard let url = URL(string: urlString) else {return}
        
        URLSession.shared.dataTask(with: url){ data ,response, error in
            // check error
        if let error = error {
            print("DEBUG: Failed with error: \(error.localizedDescription)")
//                self.errorMessage = error.localizedDescription
            return
        }
            
            //https connetion
            guard let httpResponse = response as? HTTPURLResponse else {
//                    self.errorMessage = "Bad Http Response"
                return
            }
            guard httpResponse.statusCode == 200 else {
//                    self.errorMessage = "Failed to fetch with Status Code : \(httpResponse.statusCode)"
                return
            }
            print("Response Code is \(httpResponse.statusCode)")
            
            //data retrieving
        guard let data = data else {return}
        guard let jsonObject = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {return}
            guard let value = jsonObject[coin] as? [String: Double] else {
                print("Failed to parse value")
                return
            }
        guard let price = value["pkr"] else {return}
            
//                self.coin = coin.capitalized
//                self.price = "PKR\(price)"
            print("DEBUG: Price in service is \(price)")
            completion(price)
        }.resume()
    }
}
