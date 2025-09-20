//
//  CallWithAiViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import Foundation

class CallWithAiViewModel: ObservableObject {
    func goToComingSoon(router: NavigationRouter){
        router.navigate(to: .comingSoon)
    }
}
