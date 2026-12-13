//
//  Linear.swift
//  SwiftOLMO
//
//  Created by Sylvan Lee Martin on 12/12/26.
//

internal import MLX

/// An OLMO-specific linear layer, which has only weights and no biases
struct LinearLayer {
    
    // MARK: Properties
    
    /// The weight matrix for this layer
    let weights: MLXArray
    
    // MARK: Initializers
    
    /// Initialize a (Guassian) random linear layer with specific dimensions
    static func random(in inSize: Int, out outSize: Int) -> LinearLayer {
        LinearLayer(weights: MLXRandom.normal([outSize, inSize]))
    }
    
    // MARK: Methods
    
    func callAsFunction(_ x: MLXArray) -> MLXArray {
        
        // We are doing row-vector convention!
        x.matmul(weights.T)
    }
    
    
}
