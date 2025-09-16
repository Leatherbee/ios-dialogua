//
//  HomeView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 10/09/25.
//
import SwiftUI

struct HomeView: View {
    @State private var yOffset = 0.0
    var body: some View {
        VStack(spacing: 32){
            HomeHeader(showFullHeader: !(yOffset > 0))
            ScrollView{
                HomeListView() 
            }
            .scrollIndicators(.hidden)
            .onScrollGeometryChange(for: Double.self) { geo in
                            geo.contentOffset.y
                        } action: { oldValue, newValue in
                            print(newValue)
                            yOffset = newValue
                        }
                
        }
        .padding()
    }
}

struct ScrollOffsetPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

extension View {
    func paddingHorizontalResponsive(iPhone: CGFloat, iPad: CGFloat) -> some View {
        let padding = UIDevice.current.userInterfaceIdiom == .pad ? iPad : iPhone
        return self.padding(.horizontal, padding)
    }
    func paddingVerticalResponsive(iPhone: CGFloat, iPad: CGFloat) -> some View {
        let padding = UIDevice.current.userInterfaceIdiom == .pad ? iPad : iPhone
        return self.padding(.vertical, padding)
    }
    func geoDivide() -> Double {
        let dividen = UIDevice.current.userInterfaceIdiom == .pad ? 4.5 : 8
        return Double(dividen)
    }
}

#Preview{
    HomeView()
}
