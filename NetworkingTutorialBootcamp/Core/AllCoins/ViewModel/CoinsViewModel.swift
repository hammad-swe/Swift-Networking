//
//  CoinsViewModel.swift
//  NetworkingTutorialBootcamp
//
//  Created by Hammad Ali on 06/12/2025.
//

import Foundation
internal import Combine

class CoinsViewModel : ObservableObject {
   @Published var coins = [Coin]()
    @Published var errorMessage: String?
    
    private let service = CoinDataService()
    
  
    init() {
//        fetchPrice(coin: "bitcoin")
        fetchCoins()
    }
    func fetchCoins(){
        
        
//        service.fetchCoins { coins, error in
//            DispatchQueue.main.async{
//                if let error = error {
//                    self.errorMessage = error.localizedDescription
//                    return
//                }
//                self.coins = coins ?? []
//            }
        
        service.fetchCoinsWithResult { result in
            switch result {
            case .success(let coins):
                self.coins = coins
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
//            for coin in coins {
//                print("DEBUG: Coin n view model in \(coin.name)")
//            }
            
        }
        
    }
    
    
//    func fetchPrice(coin : String) {
//        service.fetchPrice(coin: coin) { priceFromService in
//            DispatchQueue.main.async{
//                self.price = "PKR\(priceFromService)"
//                self.coin = coin
//            }
//            
//        }
//    }


