//
//  CoinDataService.swift
//  NetworkingTutorialBootcamp
//
//  Created by Hammad Ali on 10/12/2025.
//

import Foundation

class CoinDataService {
    
    private  let urlString = "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=20&page=1&sparkline=false&price_change_pecentage=24h&locale=en"
    
    
    func fetchCoinsWithResult(completion: @escaping (Result<[Coin], Error>) -> Void) {
        guard let url = URL(string: urlString) else {return}
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            // Optionally handle error/response status here
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {return}
            
            guard let coins = try? JSONDecoder().decode([Coin].self, from: data) else {
                print("DEBUG: Failed to decode Coins")
                return
            }
            // You can still log if desired
//            for coin in coins {
//                print("DEBUG: Coin Id : \(coin.id)")
//            }
//            print("DEBUG: Coins Decoded : \(coins)")
            completion(.success(coins))
        }.resume()
        
    }
    func fetchCoins(completion: @escaping ([Coin]?, Error?) -> Void) {
        guard let url = URL(string: urlString) else {return}
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            // Optionally handle error/response status here
            if let error = error {
                completion(nil, error)
                return
            }
            guard let data = data else {return}
            
            guard let coins = try? JSONDecoder().decode([Coin].self, from: data) else {
                print("DEBUG: Failed to decode Coins")
                return
            }
            // You can still log if desired
//            for coin in coins {
//                print("DEBUG: Coin Id : \(coin.id)")
//            }
//            print("DEBUG: Coins Decoded : \(coins)")
            completion(coins, nil)
        }.resume()
        
    }
    
    func fetchPrice(coin : String, completion: @escaping(Double) -> Void ) {
       let urlString = "https://api.coingecko.com/api/v3/simple/price?ids=\(coin)&vs_currencies=pkr"
        guard let url = URL(string: urlString) else {return}
        
        URLSession.shared.dataTask(with: url){ data ,response, error in
            // check error
        if let error = error {
            print("DEBUG: Failed with error: \(error.localizedDescription)")
            return
        }
            
            //https connetion
            guard let httpResponse = response as? HTTPURLResponse else {
                return
            }
            guard httpResponse.statusCode == 200 else {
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
            
            print("DEBUG: Price in service is \(price)")
            completion(price)
        }.resume()
    }
}

