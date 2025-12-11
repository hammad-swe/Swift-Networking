//
//  CoinsViewModel.swift
//  NetworkingTutorialBootcamp
//
//  Created by Hammad Ali on 06/12/2025.
//

import Foundation
internal import Combine

class CoinsViewModel : ObservableObject {
   @Published var coin = ""
    @Published var price = ""
    @Published var errorMessage : String?
    
    private let service = CoinDataService()
    
  
    init() {
//        fetchPrice(coin: "bitcoin")
        fetchCoins()
    }
    func fetchCoins(){
        service.fetchCoins { coins in
            for coin in coins {
                print("DEBUG: Coin n view model in \(coin.name)")
            }
            
        }
        
    }
    
    
    func fetchPrice(coin : String) {
        service.fetchPrice(coin: coin) { priceFromService in
            DispatchQueue.main.async{
                self.price = "PKR\(priceFromService)"
                self.coin = coin
            }
            
        }
    }
}

