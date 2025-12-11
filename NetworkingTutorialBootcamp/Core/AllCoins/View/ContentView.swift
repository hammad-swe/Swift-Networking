//
//  ContentView.swift
//  NetworkingTutorialBootcamp
//
//  Created by Hammad Ali on 06/12/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = CoinsViewModel()
    var body: some View {
        List{
            ForEach(viewModel.coins){ coins in
                HStack(spacing: 12){
                    Text("\(coins.marketCapRank)")
                        .foregroundColor(.gray)
                    
                    VStack(alignment: .leading, spacing: 4){
                        Text(coins.name)
                            .fontWeight(.semibold)
                        
                        Text(coins.symbol.uppercased())
                    }
                }
                .font(.footnote)
            }
        }
        .overlay {
            if let error = viewModel.errorMessage{
                Text(error)
            }
        }
//        VStack {
//            if let errorMessage = viewModel.errorMessage{
//                Text(errorMessage)
//            }
//            else{
//                Text("\(viewModel.coin): \(viewModel.price)")
//            }
//        }
//        .padding()
    }
}

#Preview {
    ContentView()
}
