//
//  CoinDataService.swift
//  NetworkingTutorialBootcamp
//
//  Created by Hammad Ali on 10/12/2025.
//

import Foundation

class CoinDataService {
    
    private  let urlString = "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=20&page=1&sparkline=false&price_change_pecentage=24h&locale=en"
    func fetchCoins() async throws -> [Coin]{
        guard let url = URL(string: urlString) else {return [] }
        print("Fetching DATA ... ")
        
        do{
            let (data, _) = try await URLSession.shared.data(from: url)
            let coins = try JSONDecoder().decode([Coin].self, from: data)
            return coins
           
        }catch{
            print("DEBUG: Error \(error.localizedDescription)")
            return []
        }
       
        
    }
    
}

extension CoinDataService{
    func fetchCoinsWithResult(completion: @escaping(Result<[Coin], CoinApiError>) -> Void) {
        guard let url = URL(string: urlString) else {return}
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            // Optionally handle error/response status here
            if let error = error {
                completion(.failure(.unknownError(error: error)))
                return
            }
            //https connetion
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.requestFailed(description: "Request Failed")))
                return
            }
            guard httpResponse.statusCode == 200 else {
                completion(.failure(.invalidStatuscode(Statuscode: httpResponse.statusCode)))
                return
            }
            print("Response Code is \(httpResponse.statusCode)")
            
            guard let data = data else {
                completion(.failure(.invalidData))
                return}
            do{
                let coins = try JSONDecoder().decode([Coin].self, from: data)
                completion(.success(coins))
            }catch{
                print("DEBUG: Failed to decode with error \(error)")
                completion(.failure(.JSONParsingFailure))
            }
            
//            guard let coins = try? JSONDecoder().decode([Coin].self, from: data) else {
//                print("DEBUG: Failed to decode Coins")
//                return
//            }
            // You can still log if desired
//            for coin in coins {
//                print("DEBUG: Coin Id : \(coin.id)")
//            }
//            print("DEBUG: Coins Decoded : \(coins)")
//            completion(.success(coins))
        }.resume()
        
    }
//    func fetchCoins(completion: @escaping ([Coin]?, Error?) -> Void) {
//        guard let url = URL(string: urlString) else {return}
//
//        URLSession.shared.dataTask(with: url) { data, response, error in
//            // Optionally handle error/response status here
//            if let error = error {
//                completion(nil, error)
//                return
//            }
//            guard let data = data else {return}
//
//            guard let coins = try? JSONDecoder().decode([Coin].self, from: data) else {
//                print("DEBUG: Failed to decode Coins")
//                return
//            }
//            // You can still log if desired
////            for coin in coins {
////                print("DEBUG: Coin Id : \(coin.id)")
////            }
////            print("DEBUG: Coins Decoded : \(coins)")
//            completion(coins, nil)
//        }.resume()
    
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
    
    




