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
        fetchPrice(coin: "bitcoin")
    }
    
    func fetchPrice(coin : String) {
        service.fetchCoin(coin: coin) { priceFromService in
            DispatchQueue.main.async{
                self.price = "PKR\(priceFromService)"
                self.coin = coin
            }
            
        }
    }
}
