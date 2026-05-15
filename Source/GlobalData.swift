//
//  GlobalData.swift
//  YPImagePicker
//
//  Created by Mohsin on 15/05/2026.
//  Copyright © 2026 Yummypets. All rights reserved.
//

import Foundation
import UIKit


func runOnBackground(afterDelay:Double = 0.0, qos: DispatchQoS = .unspecified, run :@escaping () -> ())
{
    DispatchQueue.global().asyncAfter(deadline: DispatchTime.now() + afterDelay, qos: qos, execute: run)
}

func runOnMainThread(run :() -> ())
{
    if Thread.isMainThread {
        run()
    } else {
        DispatchQueue.main.sync(execute: run)
    }
}

func onSimulator(_ run: () -> Void) {
    #if targetEnvironment(simulator)
    runOnMainThread {
        run()
    }
    #endif
}



public extension UIDevice {
    
    static var isIpad: Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
}
