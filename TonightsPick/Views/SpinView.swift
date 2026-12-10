//
//  SpinView.swift
//  TonightsPick
//
//  Created by stud on 10/12/2026.
//

import SwiftUI

struct SpinView: View {
    
    @State private var viewModel: SpinViewModel
    private let store: MovieStore
    private let colors: [Color] = [.appRed, .appGrey, .appYellow]
    
    var body: some View{
        
        ZStack{
            
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 24){
                Text("Spin It")
                    .font(.headline)
                    .foregroundStyle(Color.appRed)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer()
                
                if viewModel.movies.isEmpty {
                    Text("No movies match your filters")
                        .font(.title.bold())
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                }else{
                    
                    wheel
                    result
                    
                }
                
                Spacer()
                
                if !viewModel.movies.isEmpty {
                    spinButton
                }
                
                
            }
            .padding()
            
            
        }
        
    }
    
    private var wheel: some View{
        ZStack{
            
        }
    }
    
    @ViewBuilder
    private var result: some View{
        
    }
    
    private var spinButton: some View{
        
    }
    
}
