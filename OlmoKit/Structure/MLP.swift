//
//  MLP.swift
//  SwiftOLMO
//
//  Created by Sylvan Lee Martin on 12/12/26.
//

import Foundation
internal import MLX

/// An activation function to be used in a neural network
public enum Activation {
    case identity, sigmoid, tanh, relu, silu
    
    func callAsFunction(_ x: MLXArray) -> MLXArray {
        switch self {
        case .identity: x
        case .sigmoid:  MLX.sigmoid(x)
        case .tanh:     MLX.tanh(x)
        case .relu:     maximum(x, 0)
        case .silu:     x * MLX.sigmoid(x)
        }
    }
}

/// An OLMO-specific multi-layer perceptron
public struct MLP {
    
    // MARK: Properties
    
    /// The linear layers of this MLP
    let layers: [LinearLayer]
    
    /// The activation functions used at each layer of this MLP
    let activations: [Activation]
    
    func callAsFunction(_ x: MLXArray) -> MLXArray {
        var x = x
        
        for (layer, activation) in zip(layers, activations) {
            x = activation(layer(x))
        }
        
        return x
    }
    
}

